resource "azurerm_resource_group" "webapp" {
  name = "rg-webapp-${var.environment}"
  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
  location = var.location
}

resource "azurerm_virtual_network" "vnet-webapp" {
  name = "vnet-webapp-${var.environment}"
  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
  location            = azurerm_resource_group.webapp.location
  resource_group_name = azurerm_resource_group.webapp.name
  address_space       = var.address_space
}

resource "azurerm_subnet" "subnet-webapp" {
  name                 = "subnet-webapp-${var.environment}"
  resource_group_name  = azurerm_resource_group.webapp.name
  virtual_network_name = azurerm_virtual_network.vnet-webapp.name
  address_prefixes     = var.subnet_prefix
}

resource "azurerm_network_security_group" "nsg-webapp" {
  name = "nsg-webapp-${var.environment}"
  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
  resource_group_name = azurerm_resource_group.webapp.name
  location            = azurerm_resource_group.webapp.location
  security_rule {
    name                       = "Allow_HTTP"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

resource "azurerm_subnet_network_security_group_association" "assoc-webapp" {
  network_security_group_id = azurerm_network_security_group.nsg-webapp.id
  subnet_id                 = azurerm_subnet.subnet-webapp.id
}

resource "azurerm_public_ip" "pip-webapp" {
  name = "pip-webapp-${var.environment}"
  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
  resource_group_name = azurerm_resource_group.webapp.name
  location            = azurerm_resource_group.webapp.location
  allocation_method   = "Static"
  sku                 = "Standard"
}

resource "azurerm_network_interface" "nic-webapp" {
  name = "nic-webapp-${var.environment}"
  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
  location            = azurerm_resource_group.webapp.location
  resource_group_name = azurerm_resource_group.webapp.name
  ip_configuration {
    private_ip_address_allocation = "Dynamic"
    name                          = "Internal"
    subnet_id                     = azurerm_subnet.subnet-webapp.id
    public_ip_address_id          = azurerm_public_ip.pip-webapp.id
  }
}

resource "azurerm_linux_virtual_machine" "vm-webapp" {
  name = "vm-webapp-${var.environment}"
  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
  resource_group_name             = azurerm_resource_group.webapp.name
  location                        = azurerm_resource_group.webapp.location
  size                            = var.vm_size
  admin_username                  = "azureuser"
  admin_password                  = var.admin_password
  disable_password_authentication = false
  network_interface_ids           = [azurerm_network_interface.nic-webapp.id]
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
  custom_data = base64encode(<<-EOF
#!/bin/bash
apt update -y
apt install -y nginx
echo "<h1>Ambiente: ${var.environment}</h1>" > /var/www/html/index.html
systemctl enable nginx
systemctl start nginx
EOF
  )
}