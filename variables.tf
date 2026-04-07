# ============================================================================
# Filestore Instance Module - Variables
# ============================================================================

variable "environment" {
  description = "Deployment environment."
  type        = string

  validation {
    condition     = contains(["devl", "test", "prod"], var.environment)
    error_message = "environment must be one of: devl, test, prod."
  }
}

variable "project_code" {
  description = "Short project identifier used in resource naming."
  type        = string

  validation {
    condition     = length(var.project_code) > 0
    error_message = "project_code must not be empty."
  }
}

variable "region" {
  description = "GCP region for the provider."
  type        = string
  default     = "us-central1"
}

variable "firestore_instance_config" {
  description = "Configuration for the Google Filestore instance."
  type = object({
    base_name                   = string
    location                    = optional(string, "us-central1")
    tier                        = optional(string, "BASIC_HDD")
    capacity_gb                 = number
    network                     = string
    file_share_name             = optional(string, "vol1")
    description                 = optional(string, null)
    labels                      = optional(map(string), {})
    kms_key_name                = optional(string, null)
    deletion_protection_enabled = optional(bool, false)
    deletion_protection_reason  = optional(string, null)
  })

  validation {
    condition     = length(var.firestore_instance_config.base_name) <= 30 && can(regex("^[a-z0-9-]+$", var.firestore_instance_config.base_name))
    error_message = "base_name must be lowercase alphanumeric or dashes, max 30 characters."
  }

  validation {
    condition = contains(
      ["BASIC_HDD", "BASIC_SSD", "HIGH_SCALE_SSD", "ENTERPRISE", "ZONAL", "REGIONAL"],
      var.firestore_instance_config.tier
    )
    error_message = "tier must be one of: BASIC_HDD, BASIC_SSD, HIGH_SCALE_SSD, ENTERPRISE, ZONAL, REGIONAL."
  }

  validation {
    condition     = var.firestore_instance_config.capacity_gb >= 1024
    error_message = "capacity_gb must be at least 1024 GiB."
  }

  validation {
    condition     = length(var.firestore_instance_config.file_share_name) <= 16 && can(regex("^[a-z0-9]+$", var.firestore_instance_config.file_share_name))
    error_message = "file_share_name must be lowercase alphanumeric, max 16 characters."
  }

  validation {
    condition     = var.firestore_instance_config.deletion_protection_enabled == false || var.firestore_instance_config.deletion_protection_reason != null
    error_message = "deletion_protection_reason must be set when deletion_protection_enabled is true."
  }
}
