locals {
  prefix = "datasec-${var.environment}"

  common_tags = {
    Environment = var.environment
    Project     = "Data-Security-Lab"
    ManagedBy   = "Terraform"
  }
}
