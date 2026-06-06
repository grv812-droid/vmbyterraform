resource "azurerm_network_interface" "hexawarenic" {
    name = "hexawarenic"
    location = "eastus"
    resource_group_name = azurerm_resource_group.rg-Hexaware.name
    ip_configuration {
      name = "ipconfignic"
      private_ip_address_allocation = "Dynamic"
     public_ip_address_id = azurerm_public_ip.hexawarepublicip.id
      subnet_id = azurerm_subnet.hexawarelinksub.id
    }
}

resource "azurerm_public_ip" "hexawarepublicip" {
    name = "pubilciphexaware"
    location = "eastus"
    resource_group_name = azurerm_resource_group.rg-Hexaware.name
    allocation_method = "Static"
  
}

resource "azurerm_network_security_group" "hexawareNSG" {
    name = "hexawareNSG"
    location = "eastus"
    resource_group_name = azurerm_resource_group.rg-Hexaware.name
    security_rule {
    name                       = "NSG123"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}