# GCP Storage Bucket with Terraform

This project demonstrates how to define and provision a Google Cloud Storage bucket using Terraform. A GitHub Actions workflow runs Terraform checks and applies the configuration.

## What this project creates

The Terraform configuration creates one Cloud Storage bucket with:

- **Location:** `europe-west3` (Frankfurt)
- **Storage class:** Standard
- **Public access prevention:** Enforced
- **Force destroy:** Disabled, so Terraform will not delete a non-empty bucket automatically

The bucket starts empty. This project creates the storage infrastructure; it does not upload or process datasets.

## Prerequisites

- A Google Cloud project with an **active billing account**
- The **Cloud Storage API** enabled for that project
- Terraform CLI installed for local use
- Google Cloud CLI installed for local authentication
- A Google Cloud service account with permission to manage the bucket

Do not grant broad project-wide Owner access to the service account. Use only the permissions needed for the project.

## Configure the project

1. Create or select a Google Cloud project.
2. Link an active billing account to the project.
3. Enable the Cloud Storage API.
4. In `main.tf`, set `project` to the project’s **Project ID**.
5. Set the bucket `name` to a globally unique name. Bucket names are shared across Google Cloud customers.

## Run Terraform locally

From the repository folder, authenticate and run the Terraform commands:

```powershell
gcloud auth application-default login
terraform init
terraform fmt -check
terraform plan
terraform apply
```

Review the plan before confirming `terraform apply`. A plan previews changes; apply creates or changes resources.

## GitHub Actions

The workflow is stored in `.github/workflows/terraform.yml`. It checks out the repository, initializes Terraform, checks formatting, creates a plan, and applies the configuration.

For Google Cloud authentication, the workflow reads a GitHub Actions secret named `GCP_SA_KEY`. Store the full JSON content of the service account key in the secret:

### Workflow safety and state



The workflow currently uses Terraform’s default local state. GitHub-hosted runners are temporary, so local state does not persist between workflow runs. Configure a remote Terraform backend, such as Terraform Cloud or a dedicated GCS state bucket, before relying on repeated automated deployments.

If the workflow retains `TF_API_TOKEN`, configure it only when using a Terraform Cloud backend. Otherwise, remove that Terraform Cloud-specific setting.

## Troubleshooting

| Error or symptom                                                    | Likely cause and action                                                                                                                                  |
| ------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `terraform` is not recognized                                       | Install Terraform, reopen PowerShell, and check with `terraform -version`.                                                                               |
| `gcloud` is not recognized                                          | Install the Google Cloud CLI, reopen the terminal, and check with `gcloud --version`.                                                                    |
| Google provider cannot find Application Default Credentials locally | Run `gcloud auth application-default login`.                                                                                                             |
| GitHub Actions cannot find Google credentials                       | Confirm the `GCP_SA_KEY` secret exists and contains the full service account JSON. Confirm `GOOGLE_CREDENTIALS` is set on both the Plan and Apply steps. |
| Billing error, such as `accountDisabled`                            | Link an active billing account to the project.                                                                                                           |
| Bucket creation fails with error `409`                              | The bucket name is already taken globally. Choose a different unique name and push the change.                                                           |
| A later workflow run tries to create an existing bucket again       | The workflow is using temporary local state. Configure a remote backend so Terraform can track resources between runs.                                   |
| `set-output` deprecation warnings                                   | These warnings come from an older Terraform setup action. They are separate from Terraform plan or apply errors; update the action version.              |

## Files

- `main.tf` — Google provider and bucket configuration
- `.terraform.lock.hcl` — locked provider version and checksums
- `.github/workflows/terraform.yml` — GitHub Actions workflow
- `.gitignore` — excludes generated and local-only files
