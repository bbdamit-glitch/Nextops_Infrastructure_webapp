resource "azurerm_postgresql_flexible_server" "psql" {
    for_each = var.postgres
  name                          = each.value.name
  resource_group_name           = each.value.resource_group_name
  location                      = each.value.location
  version                       = "18"
#   delegated_subnet_id           = azurerm_subnet.example.id
#   private_dns_zone_id           = azurerm_private_dns_zone.example.id
  public_network_access_enabled = true
  administrator_login           = data.azurerm_key_vault_secret.database_username.value
  administrator_password        = data.azurerm_key_vault_secret.database_password.value
  zone                          = "1"

  storage_mb   = 32768
  storage_tier = "P4"

  sku_name   = "GP_Standard_D2s_v3"
#   depends_on = [azurerm_private_dns_zone_virtual_network_link.example]

}
resource "azurerm_postgresql_flexible_server_firewall_rule" "pqsl_firewall" {
    for_each = var.postgres
  name             = each.value.pqsl_firewall_rule_name
  server_id        = azurerm_postgresql_flexible_server.psql[each.key].id
  start_ip_address = each.value.start_ip_address
  end_ip_address   = each.value.end_ip_address
}