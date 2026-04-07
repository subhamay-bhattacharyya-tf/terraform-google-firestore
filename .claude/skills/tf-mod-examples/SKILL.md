---
name: tf-mod-examples
description: >
  Generates Terraform module example configurations covering all meaningful
  combinations of input variables. Use this skill when the user asks to
  generate examples, scaffold example directories, create tfvars combinations,
  or produce a complete examples/ folder for a Terraform module. Trigger when
  the user says "generate all examples", "scaffold examples", "create example
  combinations", or "fill in the examples directory". Also trigger when the
  user shares a variables.tf and asks for example usage across all options.
---

# Terraform Module Examples — Generator Skill

This skill generates a complete `examples/` directory tree for a Terraform
module by reading `variables.tf` and producing one standalone example per
meaningful feature combination.

---

## How to Use This Skill

1. Read `variables.tf` (and `versions.tf` if present) from the current module root.
2. Identify every optional field and enumerate its allowed values from `validation` blocks or type annotations.
3. Derive the example matrix using the rules below.
4. Write each example as a self-contained directory under `examples/` with its own `main.tf`, `variables.tf`, `terraform.tfvars`, and `README.md`.

---

## Step 1 — Enumerate Axes

For each optional field in the root `firestore_instance_config` object (or equivalent), record:

| Axis | Values |
|---|---|
| `tier` | `BASIC_HDD`, `BASIC_SSD`, `HIGH_SCALE_SSD`, `ENTERPRISE`, `ZONAL`, `REGIONAL` |
| `location` | `us-central1`, `us-east1`, `europe-west1`, `asia-east1` (region for ENTERPRISE/REGIONAL; append zone suffix e.g. `-a` for zonal tiers) |
| `capacity_gb` | varies by tier (1024+ for BASIC_HDD, 2560+ for BASIC_SSD, 10240+ for HIGH_SCALE_SSD) |
| `file_share_name` | `vol1` (default), custom alphanumeric name |
| `kms_key_name` | absent, present (placeholder value) |
| `deletion_protection_enabled` | `true`, `false` |
| `labels` | absent, present |
| `description` | absent, present |

---

## Step 2 — Example Matrix

Do **not** generate the full cartesian product. Instead produce these named
examples, each exercising a distinct capability or realistic deployment pattern:

| Directory | Purpose | Key axes exercised |
|---|---|---|
| `basic/` | Minimal required fields only | BASIC_HDD, defaults everywhere |
| `basic-ssd/` | SSD-backed NFS storage | `tier=BASIC_SSD`, increased capacity |
| `high-scale-ssd/` | High-throughput workload | `tier=HIGH_SCALE_SSD`, large capacity |
| `enterprise/` | Regional HA with enterprise tier | `tier=ENTERPRISE`, regional location |
| `zonal/` | Zonal instance (new tier model) | `tier=ZONAL` |
| `regional/` | Regional instance (new tier model) | `tier=REGIONAL` |
| `with-deletion-protection/` | Prevent accidental deletion | `deletion_protection_enabled=true`, reason set |
| `with-kms/` | CMEK encryption at rest | `kms_key_name` placeholder |
| `with-labels/` | Resource labelling | `labels` map with env/team/cost-centre |
| `with-custom-share/` | Custom NFS export name | custom `file_share_name` |
| `complete/` | All features on | enterprise tier, deletion protection, kms, labels, description |

---

## Step 3 — File Structure per Example

Each example directory must contain exactly these four files:

```
examples/<name>/
├── main.tf            # module call block only — no provider block
├── variables.tf       # re-declare only the variables consumed in main.tf
├── terraform.tfvars   # concrete values for every variable in variables.tf
└── README.md          # one-paragraph description + usage snippet
```

### `main.tf` template

```hcl
module "<name>" {
  source = "../../"

  environment  = var.environment
  project_code = var.project_code
  region       = var.region

  firestore_instance_config = {
    base_name = var.base_name
    network   = var.network
    # ... only include fields relevant to this example
  }
}
```

### `variables.tf` template

```hcl
variable "environment"  { type = string }
variable "project_code" { type = string }
variable "region"       { type = string  default = "us-central1" }
variable "base_name"    { type = string }
variable "network"      { type = string }
```

### `terraform.tfvars` template

```hcl
environment  = "devl"
project_code = "demo"
region       = "us-central1"
base_name    = "<example-slug>"
network      = "default"
```

### `README.md` template

```markdown
# <Example Title>

One sentence describing what this example demonstrates.

## Usage

\`\`\`bash
terraform init -backend=false
terraform validate
\`\`\`
```

---

## Step 4 — Validation Rules

After writing all files:

1. Run `terraform fmt -recursive examples/` to format all generated files.
2. Run `terraform init -backend=false && terraform validate` inside each example directory and report any errors.
3. Fix any errors before returning.

---

## Step 5 — Output Summary

After all files are written and validated, print a table:

| Example | Files written | Validated |
|---|---|---|
| `basic/` | 4 | ✓ |
| ... | ... | ... |
