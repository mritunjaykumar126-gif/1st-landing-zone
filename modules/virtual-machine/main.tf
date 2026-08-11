resource "azurerm_virtual_machine" "vmac" {

 for_each = var.vmac 
 name=each.value.name
 location = each.value.location
 resource_group_name = each.value.resource_group_name
 vm_size=each.value.vm_size

  network_interface_ids = [
  data.azurerm_network_interface.nic[each.key].id
]
  storage_os_disk {
    name              = "myosdisk1"
    caching           = "ReadWrite"
    create_option     = "FromImage"
    managed_disk_type = "Standard_LRS"
  }
  storage_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}