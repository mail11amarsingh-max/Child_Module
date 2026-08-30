resource "azurerm_subnet" "bsubnet" {
  for_each = var.basition
  name                 = each.value.name
  resource_group_name  = each.value.resource_group_name
  virtual_network_name = each.value.virtual_network_name
  address_prefixes     =each.value.address_prefixes
}
resource "azurerm_bastion_host" "as1" {
  for_each = var.basition
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name                 = "configuration"
    subnet_id            = azurerm_subnet.bsubnet[each.key].id
    public_ip_address_id = each.value.public_ip_address_id
  }
}