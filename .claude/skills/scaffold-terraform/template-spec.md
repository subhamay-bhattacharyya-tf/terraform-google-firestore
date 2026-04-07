# Terraform Template Specification

Generate these files in the `/` directory:

**main.tf:** _(delegate to `tf-mod-main` skill)_

- Google Filestore Instance using the `terraform-google-module-template` module (source: `github.com/subhamay-bhattacharyya-tf/terraform-google-module-template`)
- Follow the GCP provider reference and core authoring patterns from the `tf-mod-main` skill

**locals.tf:**

A map type local must be created from the input variable and the Filestore instance name must be in the following format:

```text
<project_code>-<base_name>-<location>-<environment>
```

**variables.tf:** _(delegate to `tf-mod-vars` skill)_

Use the `tf-mod-vars` skill to author this file. Apply the GCP provider reference and validation patterns. The variable schema is:

| Variable | Type | Required | Notes |
| --- | --- | --- | --- |
| `environment` | `string` | Yes | One of: `devl`, `test`, `prod` |
| `project_code` | `string` | Yes | Short identifier for naming standardization |
| `region` | `string` | No | Default: `us-central1` |
| `firestore_instance_config` | `object` | Yes | See attribute table below |

`firestore_instance_config` attributes:

| Attribute | Type | Required | Default | Validation |
| --- | --- | --- | --- | --- |
| `base_name` | `string` | Yes | — | Alphanumeric or dashes, max length ≤ 30 |
| `location` | `string` | No | `us-central1` | Region or zone where the instance is deployed (region for ENTERPRISE/REGIONAL tiers; zone for all others) |
| `tier` | `string` | No | `BASIC_HDD` | One of: `BASIC_HDD`, `BASIC_SSD`, `HIGH_SCALE_SSD`, `ENTERPRISE`, `ZONAL`, `REGIONAL` |
| `capacity_gb` | `number` | Yes | — | Storage capacity in GiB (min 1024 for BASIC_HDD, 2560 for BASIC_SSD) |
| `network` | `string` | Yes | — | VPC network name or self-link |
| `file_share_name` | `string` | No | `vol1` | NFS export name; alphanumeric, max length ≤ 16 |
| `description` | `string` | No | `null` | Human-readable description |
| `labels` | `map(string)` | No | `{}` | GCP resource labels |
| `kms_key_name` | `string` | No | `null` | CMEK key resource name for encryption at rest |
| `deletion_protection_enabled` | `bool` | No | `false` | Prevent accidental deletion |
| `deletion_protection_reason` | `string` | No | `null` | Required when `deletion_protection_enabled = true` |

**outputs.tf:**

- Outputs for all standard Google Filestore Instance attributes:
  - `instance_id`
  - `instance_name`
  - `project`
  - `location`
  - `tier`
  - `networks`
  - `file_shares`
  - `create_time`


**versions.tf:**

- Versions.tf should be in the following format

```hcl

terraform {
  required_version = ">= 1.3.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 7.23.0"
    }
  }
}

provider "google" {
  region = var.region
}
```

**examples/:** _(delegate to `tf-mod-examples` skill)_

Use the `tf-mod-examples` skill to scaffold the full example matrix. Each example must be a self-contained, independently validatable Terraform configuration under `examples/<name>/` with its own `main.tf`, `variables.tf`, `terraform.tfvars`, and `README.md`.

**test/:**

- `test/filestore_instance_basic_test.go`: This Terratest tests the basic Filestore instance configuration.

**package.json:**

- `github/workflows/ci.yaml`: This is the CI Pipeline. Add all the tests in the terratest job.

Ensure the name is always the repository name.

**package-lock.json:**

Ensure the name is always the repository name.

**CONTRIBUTING.md:**

Ensure in the CONTRIBUTING.md, Reporting Issues must always links to the current repository.

**README.md:** _(delegate to `tf-mod-readme` skill)_

Use the `tf-mod-readme` skill to generate this file. The skill will:

- Auto-resolve the repository name from the current git root
- Check and create the gist badge file if missing
- Populate all badge URLs pointing to the current repository
- Produce terraform-docs-compatible inputs/outputs tables
- Follow markdownlint rules (MD060 table column style)
