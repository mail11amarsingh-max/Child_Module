# Naya Subnet Create karne ke liye:
resource "azurerm_subnet" "new_subnet" {
  for_each             = var.vertual_machine
  name                 = each.value.name_subnet
  resource_group_name  = each.value.rg
  virtual_network_name = each.value.vnet_name
  address_prefixes     = ["10.0.2.0/24"] # Apne VNet ke CIDR ke according IP range dein
}
resource "azurerm_network_interface" "nic" {
  for_each            = var.vertual_machine
  name                = each.value.name_nic
  location            = each.value.location
  resource_group_name = each.value.rg

  ip_configuration {
    name                          = "frontend-ipconfig"
    subnet_id                     = data.azurerm_subnet.subnet1[each.key].id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = data.azurerm_public_ip.pub_ip[each.key].id
  }
}

resource "azurerm_linux_virtual_machine" "vm" {
  for_each = var.vertual_machine

  name                            = each.value.name
  resource_group_name             = each.value.rg
  location                        = each.value.location
  size                            = each.value.size
  admin_username                  = each.value.admin_username
  admin_password                  = each.value.admin_password
  disable_password_authentication = false

  network_interface_ids = [azurerm_network_interface.nic[each.key].id, ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "UbuntuServer"
    sku       = "16.04-LTS"
    version   = "latest"
  }
}