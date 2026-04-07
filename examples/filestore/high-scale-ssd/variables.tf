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
  default = 10240
}

variable "network" {
  type    = string
  default = "default"
}

variable "location" {
  type    = string
  default = "us-central1-a"
}
