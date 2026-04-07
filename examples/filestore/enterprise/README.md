# Enterprise Example

A Filestore instance using the ENTERPRISE tier with regional HA. Deployed to a region (e.g. `us-central1`) rather than a zone; data is replicated across zones for resilience.

## Usage

```bash
terraform init -backend=false
terraform validate
```
