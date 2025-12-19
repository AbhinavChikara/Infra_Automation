virtual_machines = {
  "vm1" = {
    nic_name             = "nic-vm1"
    subnet_name          = "subnet_chikara1"
    virtual_network_name = "vnet_chikara1"
    pip_name             = "pip_chikara1"
    name                 = "vm_chikara1"
    resource_group_name  = "rg_chikara1"
    location             = "centralindia"
    size                 = "Standard_B1s"
    admin_username       = "adminuser"
    admin_password       = "P@ssword1234"
    source_image_reference = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts"
      version   = "latest"
    }
  }
}
