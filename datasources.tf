data "azurerm_resource_group" "example" {
  name = "terraform-task-3"
}
data "azurerm_virtual_network" "example" {
  name                = azurerm_virtual_network.main.name
  resource_group_name = data.azurerm_resource_group.example.name
}
data "azurerm_network_interface" "example" {
  name                = azurerm_network_interface.main.name
  resource_group_name = data.azurerm_resource_group.example.name
}
data "azurerm_subnet" "example" {
  name                 = azurerm_subnet.internal.name
  resource_group_name  = data.azurerm_resource_group.example.name
  virtual_network_name = azurerm_virtual_network.main.name
}
data "azurerm_virtual_machine" "example" {
  name                = azurerm_virtual_machine.main.name
  resource_group_name = data.azurerm_resource_group.example.name
}

data "azurerm_public_ip" "example" {
  name                = azurerm_public_ip.example.name
  resource_group_name = data.azurerm_resource_group.example.name
}

output "public_ip_address" {
  value = data.azurerm_public_ip.example.ip_address
}