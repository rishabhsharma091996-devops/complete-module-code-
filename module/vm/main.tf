resource "azurerm_resource_group" "rh" {

    for_each = var.mod_vm

    name = each.value.rg_name
    location = each.value.rg_location
  
}

resource "azurerm_virtual_network" "vnet" {

    for_each = var.mod_vm

    name = each.value.vnet_name
    resource_group_name = azurerm_resource_group.rh[each.key].name
    location = azurerm_resource_group.rh[each.key].location
    address_space = ["10.0.0.0/16"]
  
}

resource "azurerm_subnet" "sub" {

    for_each = var.mod_vm

    name = each.value.subnet_name
    resource_group_name = azurerm_resource_group.rh[each.key].name
    virtual_network_name = azurerm_virtual_network.vnet[each.key].name
    address_prefixes = ["10.0.0.0/24"]
}

resource "azurerm_network_interface" "nic" {

    for_each = var.mod_vm

name = each.value.nic_name
    resource_group_name = azurerm_resource_group.rh[each.key].name
    location = azurerm_resource_group.rh[each.key].location

    ip_configuration{

      name = "ipaddress"
      private_ip_address_allocation = "Dynamic"
      subnet_id = azurerm_subnet.sub[each.key].id
    } 
}

resource "azurerm_linux_virtual_machine" "vim" {

    for_each = var.mod_vm

    name = each.value.vm_name
    resource_group_name = azurerm_resource_group.rh[each.key].name
    location = azurerm_resource_group.rh[each.key].location
    size = "Standard_D2s_v3"
    admin_username = "rish"
    admin_password = "Rish12233"
    disable_password_authentication = false
    network_interface_ids = [azurerm_network_interface.nic[each.key].id]

    source_image_reference {

        publisher = "Canonical"
        offer = "0001-com-ubuntu-server-jammy"
sku= "22_04-lts"
version = "latest"

    }

    os_disk {
caching = "ReadWrite"
storage_account_type = "Standard_LRS"

    }
}