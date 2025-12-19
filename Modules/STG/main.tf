resource "azurerm_storage_account" "STG" {
    for_each = var.stgs
  name                     = each.value.name
  resource_group_name      = each.value.resource_group_name
  location                 = each.value.location
  account_tier             = each.value.account_tier
  account_replication_type = each.value.account_replication_type
  tags                     = each.value.tags
}
# #   identity {
# #     type = "SystemAssigned"
# #   }
# # }



# data "azurerm_client_config" "current" {}

# # -----------------------------------------
# # 1. KEY VAULT FOR EACH STORAGE ACCOUNT
# # -----------------------------------------
# resource "azurerm_key_vault" "stg_kv" {
#   for_each = var.stgs

#   name                = "${each.key}-kv01"
#   location            = each.value.location
#   resource_group_name = each.value.resource_group_name
#   tenant_id           = data.azurerm_client_config.current.tenant_id

#   sku_name = "standard"

#   access_policy {
#     tenant_id = data.azurerm_client_config.current.tenant_id
#     object_id = data.azurerm_client_config.current.object_id

#     secret_permissions = ["Get", "List"]
#     key_permissions    = ["Get", "List", "Create"]
#   }
# }

# # -----------------------------------------
# # 2. KEY VAULT KEY (CMK)
# # -----------------------------------------
# resource "azurerm_key_vault_key" "stg_cmk" {
#   for_each = var.stgs

#   name         = "${each.key}-cmk01"
#   key_vault_id = azurerm_key_vault.stg_kv[each.key].id
#   key_type     = "RSA"
#   key_size     = 2048

#   # Required key operations for the key
#   key_opts = [
#     "encrypt",
#     "decrypt",
#     "sign",
#     "verify",
#     "wrapKey",
#     "unwrapKey",
#   ]
# }

# # -----------------------------------------
# # 3. STORAGE ACCOUNT WITH CMK ENCRYPTION
# # -----------------------------------------
# resource "azurerm_storage_account" "STG" {
#   for_each = var.stgs

#   name                     = each.value.name
#   resource_group_name      = each.value.resource_group_name
#   location                 = each.value.location
#   account_tier             = each.value.account_tier
#   account_replication_type = each.value.account_replication_type
#   tags                     = each.value.tags

#   identity {
#     type = "SystemAssigned"
#   }

#   # CMK encryption is configured via a separate azurerm_storage_account_customer_managed_key resource
#   # (the storage_account resource in this provider version does not accept an 'encryption' block)
# }

# # -----------------------------------------
# # 4. ACCESS POLICY FOR STORAGE IDENTITY
# # -----------------------------------------
# resource "azurerm_key_vault_access_policy" "stg_policy" {
#   for_each = var.stgs

#   key_vault_id = azurerm_key_vault.stg_kv[each.key].id
#   tenant_id    = data.azurerm_client_config.current.tenant_id
#   object_id    = azurerm_storage_account.STG[each.key].identity.principal_id

#   key_permissions = [
#     "get",
#     "wrapKey",
#     "unwrapKey"
#     ]
# }

# # -----------------------------------------
# # 3.1 CUSTOMER MANAGED KEY ASSOCIATION (CMK)
# # -----------------------------------------
# # resource "azurerm_storage_account_customer_managed_key" "stg_cmk_assoc" {
# #   for_each = var.stgs

# #   storage_account_id = azurerm_storage_account.STG[each.key].id
# #   key_vault_key_id   = azurerm_key_vault_key.stg_cmk[each.key].id
# # }



# # -----------------------------------------
# # 4. ACCESS POLICY FOR STORAGE IDENTITY
# # -----------------------------------------
# resource "azurerm_key_vault_access_policy" "stg_policy" {
#   for_each = var.stgs

#   key_vault_id = azurerm_key_vault.stg_kv[each.key].id
#   tenant_id    = data.azurerm_client_config.current.tenant_id
#   object_id    = azurerm_storage_account.STG[each.key].identity.principal_id

#   key_permissions = [
#     "get",
#     "wrapKey",
#     "unwrapKey"
#   ]
# }
