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
