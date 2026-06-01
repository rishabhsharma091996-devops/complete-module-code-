resource "azurerm_resource_group" "rh" {

   for_each = var.rg_var
   
   
    name = each.value.rg_name
    location = each.value.rg_location 
  
}


  