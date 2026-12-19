output "webapp-public-ip-address" {
  value       = azurerm_public_ip.pip-webapp.ip_address
  description = "Exibir o endereço IP da máquina web-app criada"
}