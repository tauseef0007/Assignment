variable "nsgs" {
    type = map(object({
    name   =string
    location =string
    resource_group_name =string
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