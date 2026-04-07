module "filestore" {
  source = "../../.."

  environment  = var.environment
  project_code = var.project_code
  region       = var.region

  firestore_instance_config = {
    base_name                   = var.base_name
    capacity_gb                 = var.capacity_gb
    network                     = var.network
    location                    = var.location
    tier                        = "ENTERPRISE"
    file_share_name             = var.file_share_name
    description                 = var.description
    kms_key_name                = var.kms_key_name
    deletion_protection_enabled = true
    deletion_protection_reason  = var.deletion_protection_reason
    labels = {
      environment = var.environment
      team        = "platform"
      cost-centre = "infra"
    }
  }
}
