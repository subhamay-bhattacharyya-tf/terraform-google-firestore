module "filestore" {
  source = "../../.."

  environment  = var.environment
  project_code = var.project_code
  region       = var.region

  firestore_instance_config = {
    base_name   = var.base_name
    capacity_gb = var.capacity_gb
    network     = var.network
    labels = {
      environment = var.environment
      team        = "platform"
      cost-centre = "infra"
    }
  }
}
