variable "environment" {
  type = string
}

variable "project_code" {
  type = string
}

variable "region" {
  type    = string
  default = "us-central1"
}

variable "base_name" {
  type = string
}

variable "capacity_gb" {
  type    = number
  default = 1024
}

variable "network" {
  type    = string
  default = "default"
}

variable "location" {
  type    = string
  default = "us-central1"
}

variable "file_share_name" {
  type    = string
  default = "data"
}

variable "description" {
  type    = string
  default = null
}

variable "kms_key_name" {
  type    = string
  default = null
}

variable "deletion_protection_reason" {
  type = string
}
