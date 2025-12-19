resource "azurerm_network_security_group" "nsgs" {
for_each = var.nsgs
name = each.value.name
location = each.value.location
resource_group_name = each.value.resource_group_name

}

resource "azurerm_virtual_network" "vnets" {
  for_each = var.vnets
    name = each.value.name
    location = each.value.location
    resource_group_name = each.value.resource_group_name
    address_space = each.value.address_space
    dns_servers = each.value.dns_servers

    
  subnet {
    name             = "subnet"
    address_prefixes = ["10.0.1.0/24"]
  }

}



# resource "azurerm_subnet" "subnets" {
#   for_each = var.subnets
#   name                 = each.value.name
#   resource_group_name  = each.value.resource_group_name
#   virtual_network_name = each.value.virtual_network_name
#   address_prefixes     = each.value.address_prefixes
#   depends_on = [ azurerm_virtual_network.vnets ]
# }