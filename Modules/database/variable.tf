variable "sql_servers" {
  type = map(object({
    name                         = string
    resource_group_name          = string
    location                     = string
    version                      = string
    administrator_login          = string
    administrator_login_password = string
  }))
}

variable "sql_databases" {
  type = map(object({
    name                = string
    server_key          = string
    sku_name            = string
    max_size_gb         = number
  }))
}

variable "firewall_rules" {
  type = map(object({
    name      = string
    start_ip  = string
    end_ip    = string
    server_key = string
  }))
}

# variable "kv_secrets" {
#   type = map(object({
#     name          = string
#     key_vault_id  = string
#   }))
# }
# variable "sql_administrators" {
#   type = map(object({
#     administrator_type = string
#     login              = string
#     sid                = string
#     tenant_id          = string
#     server_key         = string
#   }))
# }
# variable "sql_virtual_network_rules" {
#   type = map(object({
#     name                 = string
#     subnet_id            = string
#     ignore_missing_vnet_service_endpoint = bool
#     server_key          = string
#   }))
# }
variable "kv_secrets" {
  description = "Map of Key Vault secrets used by this module. Each map value must contain `name` and `key_vault_id`."
  type = map(object({
    name         = string
    key_vault_id = string
  }))

}
