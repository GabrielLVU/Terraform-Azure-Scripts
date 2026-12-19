variable "environment" {
  type = string
}

variable "location" {
  type = string
}

variable "address_space" {
  type = list(string)
}

variable "subnet_prefix" {
  type = list(string)
}

variable "vm_size" {
  type = string
}

variable "admin_password" {
  type      = string
  sensitive = true
}

