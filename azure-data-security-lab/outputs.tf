output "key_vault_uri" {
  description = "URI do cofre Key Vault"
  value       = azurerm_key_vault.main.vault_uri
}

output "storage_account_name" {
  description = "Nome único gerado para a Storage Account"
  value       = azurerm_storage_account.main.name
}