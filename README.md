# AZlearnGit-Project

Deploys the [learnGitBranching](https://github.com/pcottle/learnGitBranching) web app to Azure using Terraform and GitHub Actions.

The app runs as a container in **Azure Container Apps**. The image is stored in **Azure Container Registry (ACR)**, and traffic reaches the app through **Azure Front Door** on a custom domain (`labs.abdirahman.forum`).

## Overview

This project is a hands-on exercise in building a complete Azure deployment pipeline with infrastructure as code. The goal is to take a real application from source code to a running, HTTPS-secured site on a custom domain, with no manual portal clicks and no stored cloud credentials.

## Application On Azure Container Apps :
<img width="1917" height="1010" alt="Screenshot 2026-12-07 232955" src="https://github.com/user-attachments/assets/33834005-7b2a-4994-8c48-3ac08a5c7b94" />


How it works end to end:

1. **Build:** a GitHub Actions workflow builds the app's Docker image, patches OS packages, and scans it with Trivy. HIGH or CRITICAL vulnerabilities block the push.
2. **Store:** the image is pushed to a private Azure Container Registry, tagged with the commit SHA.
3. **Deploy:** Terraform creates the infrastructure and points the Container App at the chosen image tag.
4. **Serve:** users reach the app through Azure Front Door, which handles the custom domain and a managed TLS certificate and forwards traffic to the Container App.

### Design and security choices

- **No secrets in GitHub:** workflows sign in to Azure using OpenID Connect (OIDC) with a managed identity. The identity is limited to the exact repository.
- **Least privilege:** the app's identity has `AcrPull` on the registry only. The ACR admin user is disabled. The pipeline identity gets only the roles it needs (workload resource group, state storage, and the DNS zone).
- **Restricted ingress:** the Container App only accepts HTTPS and only from Azure Front Door's backend IP ranges. These ranges are shared by all Front Door customers, so this narrows access but does not identify your Front Door specifically.
- **Remote Terraform state:** state is kept in a private Azure Storage container, authenticated with Entra ID rather than storage keys.
- **Autoscaling:** the app is stateless and runs 1 to 3 replicas, scaling on HTTP concurrency (50 concurrent requests per replica).
- **TLS:** the Front Door managed certificate enforces TLS 1.2 or higher, and HTTP is redirected to HTTPS.
- **Manual, confirmed operations:** every workflow is run by hand, and destroy requires typing `destroy`.

## Architecture

<img width="1774" height="887" alt="Azure CI_CD Deployment Flow" src="https://github.com/user-attachments/assets/12749c3f-85cf-4c39-9fac-7b208d3b37b4" />



### Components

| Component | Purpose |
| --- | --- |
| Azure Container Apps | Runs the application container |
| Azure Container Registry | Stores the Docker images |
| Azure Front Door | Public entry point; forwards traffic to the Container App |
| Azure DNS + Front Door custom domain | Serves the app on `labs.abdirahman.forum` with a managed certificate |
| Log Analytics | Monitoring and logs |
| Managed identity (OIDC) | Lets GitHub Actions sign in to Azure without stored secrets |

## Repository structure

```text
.
├── .github/
│   └── workflows/
│       ├── acr-build-push.yml     # Build, Trivy scan, push image to ACR
│       ├── terraform-apply.yml    # Plan and apply the infrastructure
│       └── terraform-destroy.yml  # Destroy the infrastructure (needs confirmation)
├── infra/
│   ├── bootstrap/                 # One-time setup: state storage, GitHub identity, roles
│   ├── modules/
│   │   ├── container-app/         # Container App, environment and identity
│   │   ├── container-registry/    # ACR
│   │   ├── dns/                   # Front Door custom domain and DNS records
│   │   ├── front-door/            # Front Door profile, endpoint, origin, route
│   │   └── monitoring/            # Log Analytics workspace
│   ├── main.tf                    # Wires the modules together
│   ├── outputs.tf
│   ├── variables.tf
│   └── versions.tf
├── learnGitBranching/             # Application source (Git submodule)
├── .gitmodules
└── README.md
```

## GitHub Actions workflows

All workflows are started manually (**Actions** tab, then **Run workflow**).

| Workflow | File | What it does | Input |
| --- | --- | --- | --- |
| Build and push to ACR | [acr-build-push.yml](.github/workflows/acr-build-push.yml) | Builds the Docker image, patches OS packages, scans with Trivy (blocks on HIGH/CRITICAL), pushes to ACR | `docker_push`: type `yes` |
| Terraform apply | [terraform-apply.yml](.github/workflows/terraform-apply.yml) | Plans and applies the infrastructure and deploys the image | `image_tag`: commit SHA of the pushed image, or `placeholder` for the first deploy |
| Terraform destroy | [terraform-destroy.yml](.github/workflows/terraform-destroy.yml) | Destroys the infrastructure | Confirmation: type `destroy` |

<!-- Add workflow screenshots here, for example: -->
<!-- ![Workflow runs](docs/workflows.png) -->
<img width="597" height="550" alt="lolol" src="https://github.com/user-attachments/assets/d739d38b-3f81-48d8-a958-98170b919e82" />



## Deployment order

1. Apply [infra/bootstrap](infra/bootstrap/README.md) locally once. It creates the Terraform state storage and the GitHub identity.
2. Add the GitHub repository variables listed in the bootstrap README.
3. Run **Terraform apply** with `placeholder` as the image tag. This creates the infrastructure.
4. Run **Build and push to ACR** with `yes`.
5. Run **Terraform apply** again with the commit SHA of the pushed image as the tag.
6. Open the `front_door_url` output, or `https://labs.abdirahman.forum`.
