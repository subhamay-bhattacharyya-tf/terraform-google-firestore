# ============================================================================
# Filestore Instance Module - Outputs
# ============================================================================

output "instance_id" {
  description = "The fully-qualified resource name of the Filestore instance."
  value       = google_filestore_instance.this.id
}

output "instance_name" {
  description = "The short name of the Filestore instance."
  value       = google_filestore_instance.this.name
}

output "project" {
  description = "The GCP project ID where the instance was created."
  value       = google_filestore_instance.this.project
}

output "location" {
  description = "The zone or region where the instance is deployed."
  value       = google_filestore_instance.this.location
}

output "tier" {
  description = "The service tier of the instance."
  value       = google_filestore_instance.this.tier
}

output "networks" {
  description = "The network configuration of the instance."
  value       = google_filestore_instance.this.networks
}

output "file_shares" {
  description = "The file share configuration of the instance."
  value       = google_filestore_instance.this.file_shares
}

output "create_time" {
  description = "The creation timestamp of the instance."
  value       = google_filestore_instance.this.create_time
}
