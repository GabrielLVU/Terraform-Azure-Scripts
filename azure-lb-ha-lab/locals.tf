locals {
  prefix = "lbha-${var.environment}"

  common_tags = {
    Environment = var.environment
    Project     = "LoadBalancer-HA"
    ManagedBy   = "Terraform"
  }
}