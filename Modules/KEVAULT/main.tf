
data "azurerm_client_config" "current" {
}

resource "azurerm_key_vault" "vaults" {
  for_each = var.kvaults
  name                     = each.value.name
  location                 = each.value.location
  resource_group_name      = each.value.resource_group_name
  tenant_id                = data.azurerm_client_config.current.tenant_id
sku_name                    = each.value.sku_name
soft_delete_retention_days  = lookup(each.value, "soft_delete_retention_days", 7)
purge_protection_enabled    = each.value.purge_protection_enabled



  access_policy {
    tenant_id = data.azurerm_client_config.current.tenant_id
    object_id = data.azurerm_client_config.current.object_id

  key_permissions = [
      "Create",
      "Get",
    ]

    secret_permissions = [
      "Set",
      "Get",
      "Delete",
      "Purge",
      "Recover",
      "list"
    ]
  }

  tags                     = lookup(each.value, "tags", null)
  
}

resource "azurerm_key_vault_secret" "example" {
  for_each     = var.secret
  name         = each.value.name
  value        = each.value.value
  key_vault_id = azurerm_key_vault.vaults[each.value.key_vault_id].id   # FIXED
}
