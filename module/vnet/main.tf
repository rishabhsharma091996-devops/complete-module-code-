resource "azurerm_resource_group" "rh" {

for_each = var.modvnet

    name = each.value.rg_name
    location = each.value.rg_location

  
}

resource "azurerm_virtual_network" "vnet" {

    for_each = var.modvnet

    name = each.value.vnet_name
    resource_group_name = azurerm_resource_group.rh[each.key].name
    location = azurerm_resource_group.rh[each.key].location
    address_space = ["10.0.0.0/16"]



}