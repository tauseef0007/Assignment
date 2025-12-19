variable "rg_set" {
  description = "Map of resource groups"
  type = map(object({
    name       = string
    location   = string
    managed_by = optional(string, null)
    tags       = optional(map(string))
  }))
}

variable "STG" {
  type = map(object({
    name                     = string
    resource_group_name      = string
    location                 = string
    account_tier             = string
    account_replication_type = string
    tags                     = optional(map(string))
  }))
}

variable "nsgs" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
  }))
}

variable "vnets" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
    dns_servers         = optional(list(string))
  }))
}

# variable "subnets" {
#   type = map(object({
#     name =string
#     resource_group_name = string
#     virtual_network_name =string
#     address_prefixes = list(string)
#   }))
# }
variable "kvaults" {
  type = map(object({
    name                     = string
    location                 = string
    resource_group_name      = string
    tenant_id                = string
    sku_name                 = string
    soft_delete_enabled      = bool
    purge_protection_enabled = bool
    tags                     = optional(map(string))
  }))
}

variable "secret" {
  type = map(object({
    name         = string
    value        = string
    key_vault_id = string # FIXED
  }))
}

variable "pips" {
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    allocation_method   = string
    tags                = optional(map(string))

  }))
}

variable "vms" {
  type = map(object({
    vm_name               = string
    nic_name              = string
    subnet_name           = string
    vnet_name             = string
    public_ip_name        = string
    resource_group_name   = string
    location              = string
    size                  = string
    admin_username        = string
    admin_password        = string
    network_interface_ids = list(string)

    os_disk = object({
      caching              = string
      storage_account_type = string
    })

    source_image_reference = object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
    })

    tags = map(string)
  }))
}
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
    name        = string
    server_key  = string
    sku_name    = string
    max_size_gb = number
  }))
}

variable "firewall_rules" {
  type = map(object({
    name       = string
    start_ip   = string
    end_ip     = string
    server_key = string
  }))
}


# variable "kv_secrets" {
#   # description = "Map of Key Vault secrets used by this module. Each map value must contain `name` and `key_vault_id`."
#   type = map(object({
#     name         = string
#     key_vault_id = string
#   }))
#   default = {}
# }
variable "aks_cluster" {
  description = "Configuration for the AKS cluster"

  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    dns_prefix          = string

    node_pool = object({
      name       = string
      node_count = number
      vm_size    = string
    })

    identity_type = string
    tags          = map(string)
  }))
}
