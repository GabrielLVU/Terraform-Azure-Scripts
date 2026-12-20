variable "subscription_id" {
  type        = string
  description = "ID da subscription do Azure"
  sensitive   = true
}

variable "location" {
  type        = string
  description = "Localização padrão dos recursos do Azure"
  default     = "East US"
}

variable "environment" {
  type        = string
  description = "Nome do ambiente"
  default     = "dev"
}

variable "vm_count" {
  type        = number
  description = "Quantidade de VMs no pool"
  default     = 2
}

variable "admin_password" {
  type        = string
  description = "Senha administrativa das VMs"
  sensitive   = true
}

variable "allowed_ip" {
  type        = string
  description = "IP público liberado para acesso SSH no NSG"
}