locals {
  prefix = "hubspoke-${var.environment}"

  common_tags = {
    Environment = var.environment
    Project     = "Hub-Spoke-Network"
    ManagedBy   = "Terraform"
  }
}