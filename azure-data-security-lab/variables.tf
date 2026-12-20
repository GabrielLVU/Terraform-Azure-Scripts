variable "subscription_id" {
  type        = string
  sensitive   = true
  description = "ID da Subscription"
}

variable "location" {
  type        = string
  default     = "East US"
  description = "Local padrão dos recursos"
}

variable "environment" {
  type        = string
  default     = "dev"
  description = "Ambiente de infraestrutura (dev, hml, prod)"
}

variable "allowed_ip" {
  type        = string
  description = "IP público liberado nos firewalls do Key Vault e da Storage Account"
}