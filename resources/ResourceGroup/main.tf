resource "azurerm_resource_group" "rg" {
  for_each = var.RG
  name     = each.value.name
  location = each.value.location
}

resource "azurerm_management_lock" "rg" {
  for_each = var.RG

  name       = "${each.value.name}-lock"
  scope      = azurerm_resource_group.rg[each.key].id
  lock_level = "CanNotDelete"
  notes      = "Prevents deletion of the ${each.value.name} resource group."
}