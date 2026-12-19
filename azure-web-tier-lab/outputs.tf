output "vm_public_ip" {
  description = "Endereço IP público da VM web"
  value       = azurerm_public_ip.vm.ip_address
}

output "ssh_command" {
  description = "Comando pronto para conectar via SSH"
  value       = "ssh azureuser@${azurerm_public_ip.vm.ip_address}"
}