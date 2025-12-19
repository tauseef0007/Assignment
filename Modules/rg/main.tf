resource "azurerm_resource_group" "rg" {
  for_each = var.rg_set

  name     = each.value.name
  location = each.value.location
  managed_by = each.value.managed_by
  tags = lookup(each.value, "tags", {})
}

