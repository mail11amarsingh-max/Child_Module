variable "Nsg" {

}
resource "azurerm_network_security_group" "example" {
  for_each            = var.Nsg
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name


  security_rule {
    name                       = "test123"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}