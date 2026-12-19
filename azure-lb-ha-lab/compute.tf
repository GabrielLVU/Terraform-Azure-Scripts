resource "azurerm_network_interface" "nic-main" {
  count               = var.vm_count
  name                = "nic-${local.prefix}-${count.index}"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  ip_configuration {
    name                          = "internal"
    private_ip_address_allocation = "Dynamic"
    subnet_id                     = azurerm_subnet.subnet-main-01.id
  }
  tags = local.common_tags
}

resource "azurerm_network_interface_backend_address_pool_association" "nic-be-association-main" {
  count                   = var.vm_count
  network_interface_id    = azurerm_network_interface.nic-main[count.index].id
  ip_configuration_name   = "internal"
  backend_address_pool_id = azurerm_lb_backend_address_pool.bepool-main.id
}

resource "azurerm_linux_virtual_machine" "vm-main" {
  count                           = var.vm_count
  resource_group_name             = azurerm_resource_group.main.name
  location                        = azurerm_resource_group.main.location
  name                            = "vm-${local.prefix}-${count.index}"
  size                            = "Standard_D2a_v4"
  network_interface_ids           = [azurerm_network_interface.nic-main[count.index].id]
  admin_username                  = "azureuser"
  admin_password                  = var.admin_password
  disable_password_authentication = false

  custom_data = base64encode(<<-EOF
#!/bin/bash
apt update -y
apt install -y nginx
echo "<h1>Servidor: vm-${local.prefix}-${count.index}</h1>" > /var/www/html/index.html
systemctl enable nginx
systemctl start nginx
EOF
  )

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }

  tags = local.common_tags

}

