data "azurerm_key_vault" "keyvault" {
  name                = "amitkey"
  resource_group_name = "keyvault-rg"
}
data "azurerm_key_vault_secret" "database_username" {
  name         = "dbusername"
  key_vault_id = data.azurerm_key_vault.keyvault.id
}
data "azurerm_key_vault_secret" "database_password" {
  name         = "dbpassword"
  key_vault_id = data.azurerm_key_vault.keyvault.id
}