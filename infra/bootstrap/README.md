# Bootstrap

This root configuration creates resource groups for the workload and state,
a storage account for workload Terraform state, and a GitHub Actions
deployment identity using OIDC. Both resource groups use the bootstrap
location. The workload resource group defaults to `rg-learn-git-workload`;
pass that name to the workload root's `resource_group_name` variable.

The deployment identity has Contributor and Role Based Access Control
Administrator on the workload resource group. The latter is needed to create
the Container App's ACR role assignment, but also allows the identity to
manage other role assignments in that group. It has Storage Blob Data
Contributor on the state storage account and DNS Zone Contributor on the
existing `labs.abdirahman.forum` zone in `rg-lgb-prod`. The DNS role can
manage the zone as well as its records. The bootstrap caller needs permission
to create both resource groups and bootstrap resources and to create role
assignments at each scope. If the DNS zone changes, update the DNS inputs in
both bootstrap and the workload root.

## Initial setup

Authenticate to Azure as the bootstrap caller and select the intended
subscription. Run `terraform init` and `terraform apply` from this directory.
The name and location default to `learngit` and `uksouth`. The subscription ID
can be supplied in a local `bootstrap.auto.tfvars` file, which is ignored by
Git. The `github_oidc_subject` default trusts
the `main` branch of `abdirahman1mohamed2006/AZlearnGit-Project` using the
immutable owner and repository IDs in GitHub's token. Override it if the
repository or branch changes or if the workflow uses a GitHub environment;
the value must exactly match the subject issued to the workflow.

Bootstrap uses local state initially. Store that state securely, do not commit
it to Git, and arrange a secure backup or migrate it to a separate remote
backend. The state storage account and container use `prevent_destroy`; their
removal requires an intentional configuration change.

The default state resource group and storage account are `rg-learn-git-state`
and `abdirahmantfstate01`. If these already exist but are not managed by this
bootstrap state, import them into the corresponding bootstrap resources before
applying. Review the plan carefully, including any changes to the existing
storage account. Do the same for the `tfstate` container if it already exists.
If the workload resource group already exists but is not in this bootstrap
state, import it before applying. Its `prevent_destroy` lifecycle setting
protects it from accidental Terraform deletion; removing it requires an
intentional configuration change. Deleting a resource group also deletes
the resources it contains.

## Workload backend and GitHub Actions

The workload root backend defaults to the resource group and storage account
above, the `tfstate` container, and the `workload.tfstate` key. The account and
container must exist and the caller must have blob data access before running
`terraform init` in the workload root. Shared-key authentication is disabled
on the storage account. Bootstrap state and workload state must use different
blob keys if they are ever stored in the same container. If the bootstrap
names are overridden, also update the workload backend configuration and
GitHub workflow variables. If a backend was previously initialized, check
which state it used before reconfiguring or migrating it.

Configure the GitHub Actions job with `id-token: write` and authenticate using
`azure/login` with the `deployment_client_id`, `tenant_id`, and
`subscription_id` outputs. The workflow's branch or environment must match
the configured OIDC subject. Azure role assignments can take time to
propagate.

The storage account allows public network access, but the container is
private and requires authorization. The configuration does not create a
workflow, grant permission to push images to ACR, or deploy the workload.
