output "dev_ip" {
  description = "Exibir o endereço IP da máquina de Dev"
  value       = module.app_dev.webapp-public-ip-address
}
output "prod_ip" {
  description = "Exibir o endereço IP da máquina de Prod"
  value       = module.app_prod.webapp-public-ip-address
}