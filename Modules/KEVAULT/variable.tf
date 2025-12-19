variable "kvaults" {
  type = map(object({
    name                     = string
    location                 = string
    resource_group_name      = string
    tenant_id                = string
    sku_name                 = string
    soft_delete_enabled      = bool
    purge_protection_enabled = bool
    tags                     = map(string)
  }))
}

variable "secret" {
  type = map(object({
    name          = string
    value         = string
    key_vault_id  = string   # FIXED
  }))
}