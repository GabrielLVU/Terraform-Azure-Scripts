resource "azurerm_resource_group" "main" {
  name     = "rg-${local.prefix}"
  location = var.location
  tags     = local.common_tags
}

resource "azurerm_virtual_network" "vnet-main" {
  name                = "vnet-${local.prefix}"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  address_space       = ["10.2.0.0/16"]
  tags                = local.common_tags
}

resource "azurerm_subnet" "subnet-main-01" {
  name                 = "subnet-${local.prefix}-01"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.vnet-main.name
  address_prefixes     = ["10.2.1.0/24"]
}

resource "azurerm_network_security_group" "nsg-main" {
  name                = "nsg-${local.prefix}"
  location            = azurerm_virtual_network.vnet-main.location
  resource_group_name = azurerm_resource_group.main.name
  security_rule {
    name                       = "Allow_HTTP"
    priority                   = 110
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
    source_port_range          = "*"
    destination_port_range     = "80"
  }
  security_rule {
    name                       = "Allow_SSH"
    priority                   = 120
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_address_prefix      = var.allowed_ip
    destination_address_prefix = "*"
    source_port_range          = "*"
    destination_port_range     = "22"
  }
  tags = local.common_tags
}

resource "azurerm_subnet_network_security_group_association" "nsg-main-association-01" {
  network_security_group_id = azurerm_network_security_group.nsg-main.id
  subnet_id                 = azurerm_subnet.subnet-main-01.id
}

resource "azurerm_public_ip" "pip-main-01" {
  name                = "pip-${local.prefix}-01"
  location            = azurerm_virtual_network.vnet-main.location
  resource_group_name = azurerm_virtual_network.vnet-main.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = local.common_tags
}