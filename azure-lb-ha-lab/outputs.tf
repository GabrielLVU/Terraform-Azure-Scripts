output "public_ip_address_id" {
  description = "Endereço IP publico do LoadBalancer"
  value       = azurerm_public_ip.pip-main-01.ip_address
}