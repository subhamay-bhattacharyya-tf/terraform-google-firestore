# CMEK Encryption Example

Demonstrates customer-managed encryption keys (CMEK) via Cloud KMS. The Filestore service account must have `roles/cloudkms.cryptoKeyEncrypterDecrypter` granted on the key before apply.

## Usage

```bash
terraform init -backend=false
terraform validate
```
