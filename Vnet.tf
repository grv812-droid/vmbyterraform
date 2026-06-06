resource "azurerm_virtual_network" "hexawarelink" {
    name = "hexawarelinkvnet"
    location = "eastus"
    resource_group_name = azurerm_resource_group.rg-Hexaware.name
    address_space = ["10.0.0.0/16"]
  
}