variable "stgs" {
  type = map(object({
    name                     = string
    resource_group_name      = string
    location                 = string
    account_tier             = string
    account_replication_type = string
    tags                     = optional(map(string))
  }))
}

# variable "stgs" {
#   type = map(object({
#     name                     = string
#     resource_group_name      = string
#     location                 = string
#     account_tier             = string
#     account_replication_type = string
#     tags                     = optional(map(string))
#   }))
# }
# variable "kv_secrets" {
#   # description = "Map of Key Vault secrets used by this module. Each map value must contain `name` and `key_vault_id`."
#   type = map(object({
#     name         = string
#     key_vault_id = string
#   }))
#   default = {}
# }
