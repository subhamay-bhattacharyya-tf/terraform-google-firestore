# ============================================================================
# Filestore Instance Module - Locals
# Derives the instance name from input variables.
# ============================================================================

locals {
  instance_name = "${var.project_code}-${var.firestore_instance_config.base_name}-${var.firestore_instance_config.location}-${var.environment}"
}
