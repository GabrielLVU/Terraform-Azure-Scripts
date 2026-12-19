variable "subscription_id" {
  type        = string
  description = "ID de assinatura Azure"
  sensitive   = true
}

variable "location" {
  type        = string
  description = "Região principal dos recursos"
  default     = "East US"
}

variable "environment" {
  type        = string
  description = "Ambiente de infraestrutura (dev, hml, prod)"
  default     = "dev"
}