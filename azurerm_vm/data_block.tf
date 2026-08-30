data "azurerm_subnet" "subnet1" {
  for_each             = var.vertual_machine
  name                 = each.value.name_subnet
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.rg
}


data "azurerm_public_ip" "pub_ip" {
  for_each            = var.vertual_machine
  name                = each.value.name_pip
  resource_group_name = each.value.rg
}