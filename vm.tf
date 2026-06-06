resource "azurerm_virtual_machine" "hexacom-VM" {
    name = "Hexaware-machine"
    location = "eastus"
    resource_group_name = azurerm_resource_group.rg-Hexaware.name
    network_interface_ids = [azurerm_network_interface.hexawarenic.id]
    
    vm_size = "Standard_L2aos_v4"
    storage_image_reference {
      publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server"
    version   = "latest"
    }

  storage_os_disk {
    name              = "hewareos1"
    caching           = "ReadWrite"
    create_option     = "FromImage"
    managed_disk_type = "Standard_LRS"   
  }
  os_profile {
    computer_name  = "hostname"
    admin_username = "grv812"
    admin_password = "grv812!"
  }
  os_profile_linux_config {
    disable_password_authentication = false
  }
}