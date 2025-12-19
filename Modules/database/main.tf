# --------------------------
# Read Secrets from Key Vault
# --------------------------
# data "azurerm_key_vault_secret" "example" {
#   for_each     = var.kv_secrets
#   name         = each.value.name
#   key_vault_id = each.value.key_vault_id
# }

data "azurerm_key_vault_secret" "example" {
  for_each     = var.kv_secrets
  name         = each.value.name
  key_vault_id = each.value.key_vault_id
}



# --------------------------
# SQL SERVER
# --------------------------
resource "azurerm_mssql_server" "sqlserver" {
  for_each = var.sql_servers

  name                         = each.value.name
  resource_group_name          = each.value.resource_group_name
  location                     = each.value.location
  version                      = each.value.version

  administrator_login          = each.value.administrator_login
  administrator_login_password = data.azurerm_key_vault_secret.example[each.value.administrator_login_password].value

}

# --------------------------
# SQL DATABASE
# --------------------------
resource "azurerm_mssql_database" "sqldb" {
  for_each             = var.sql_databases

  name                 = each.value.name
  server_id            = azurerm_mssql_server.sqlserver[each.value.server_key].id
  sku_name             = each.value.sku_name
  max_size_gb          = each.value.max_size_gb
}

# --------------------------
# SQL FIREWALL RULES
# --------------------------
resource "azurerm_mssql_firewall_rule" "firewall" {
  for_each = var.firewall_rules

  name            = each.value.name
  server_id       = azurerm_mssql_server.sqlserver[each.value.server_key].id
  start_ip_address = each.value.start_ip
  end_ip_address   = each.value.end_ip
}
# resource "azurerm_sql_administrator" "sqladmi" {
#     for_each = var.sql_administrators
    
#     administrator_type = each.value.administrator_type
#     login              = each.value.login
#     sid                = each.value.sid
#     tenant_id          = each.value.tenant_id
#     server_id         = azurerm_mssql_server.sqlserver[each.value.server_key].id
# server_key         = each.value.server_key
# }
# resource "azurerm_mssql_virtual_network_rule" "vnetrule" {
#     for_each = var.sql_virtual_network_rules
    
#     name                 = each.value.name
#     subnet_id            = each.value.subnet_id
#     ignore_missing_vnet_service_endpoint = each.value.ignore_missing_vnet_service_endpoint
#     server_id            = azurerm_mssql_server.sqlserver[each.value.server_key].id
# }