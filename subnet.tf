resource "azurerm_subnet" "hexawarelinksub" {
    name = "hexawarelinksubnet"
    resource_group_name = azurerm_resource_group.rg-Hexaware.name
    virtual_network_name = azurerm_virtual_network.hexawarelink.name
    address_prefixes = ["10.0.0.0/24"]
}