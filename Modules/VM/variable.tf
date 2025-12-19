
variable "vms" {
  type = map(object({
    vm_name               = string
    nic_name              = string
    subnet_name           = string
    vnet_name             = string
    public_ip_name       = string
    resource_group_name  = string
    location             = string    
    size                 = string
    admin_username       = string
    admin_password       = string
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
variable "kv_secrets" {
  type = map(object({
    name          = string
    value         = string
    key_vault_id  = string
  }))
}
