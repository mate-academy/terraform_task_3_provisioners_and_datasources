data "azurerm_virtual_network" "main" {
  name                = "vnet"
  resource_group_name = var.resource_group_name
}

data "azurerm_subnet" "main" {
  name                 = "default"
  virtual_network_name = data.azurerm_virtual_network.main.name
  resource_group_name  = var.resource_group_name
}

data "azurerm_network_interface" "main" {
  name                = "matebox"
  resource_group_name = var.resource_group_name
}

data "azurerm_virtual_machine" "main" {
  name                = var.vm_name
  resource_group_name = var.resource_group_name
}

data "azurerm_public_ip" "main" {
  name                = "linuxboxpip"
  resource_group_name = var.resource_group_name
}
