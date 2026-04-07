# ============================================================================
# Filestore Instance Module - Main
# Creates and manages a Google Filestore instance.
# ============================================================================

resource "google_filestore_instance" "this" {
  name     = local.instance_name
  location = var.firestore_instance_config.location
  tier     = var.firestore_instance_config.tier

  description  = var.firestore_instance_config.description
  labels       = var.firestore_instance_config.labels
  kms_key_name = var.firestore_instance_config.kms_key_name

  deletion_protection_enabled = var.firestore_instance_config.deletion_protection_enabled
  deletion_protection_reason  = var.firestore_instance_config.deletion_protection_reason

  file_shares {
    name        = var.firestore_instance_config.file_share_name
    capacity_gb = var.firestore_instance_config.capacity_gb
  }

  networks {
    network = var.firestore_instance_config.network
    modes   = ["MODE_IPV4"]
  }
}
