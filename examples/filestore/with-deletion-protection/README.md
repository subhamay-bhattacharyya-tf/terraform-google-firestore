# Deletion Protection Example

Demonstrates enabling deletion protection on a Filestore instance. You must set `deletion_protection_enabled = false` and re-apply before `terraform destroy` will succeed.

## Usage

```bash
terraform init -backend=false
terraform validate
```
