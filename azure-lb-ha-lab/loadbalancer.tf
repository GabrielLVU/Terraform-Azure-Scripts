resource "azurerm_lb" "lb-main" {
  name                = "lb-${local.prefix}-01"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  sku                 = "Standard"

  frontend_ip_configuration {
    name                 = "PublicIpAddress"
    public_ip_address_id = azurerm_public_ip.pip-main-01.id
  }

  tags = local.common_tags
}

resource "azurerm_lb_backend_address_pool" "bepool-main" {
  name            = "bepool-${local.prefix}"
  loadbalancer_id = azurerm_lb.lb-main.id
}

resource "azurerm_lb_probe" "probe-main" {
  name            = "probe-http-${local.prefix}"
  loadbalancer_id = azurerm_lb.lb-main.id
  protocol        = "Http"
  port            = 80
  request_path    = "/"
}

resource "azurerm_lb_rule" "lb-rule-main" {
  name                           = "rule-http-${local.prefix}"
  loadbalancer_id                = azurerm_lb.lb-main.id
  probe_id                       = azurerm_lb_probe.probe-main.id
  protocol                       = "Tcp"
  frontend_port                  = 80
  backend_port                   = 80
  frontend_ip_configuration_name = "PublicIpAddress"
  backend_address_pool_ids       = [azurerm_lb_backend_address_pool.bepool-main.id]
  load_distribution              = "SourceIP"
}

resource "azurerm_lb_nat_rule" "ssh_vm0" {
  name                           = "nat-ssh-vm0-${local.prefix}"
  resource_group_name            = azurerm_resource_group.main.name
  loadbalancer_id                = azurerm_lb.lb-main.id
  protocol                       = "Tcp"
  frontend_port                  = 50000
  backend_port                   = 22
  frontend_ip_configuration_name = "PublicIpAddress"
}

resource "azurerm_network_interface_nat_rule_association" "ssh_vm0_assoc" {
  network_interface_id  = azurerm_network_interface.nic-main[0].id
  ip_configuration_name = "internal"
  nat_rule_id           = azurerm_lb_nat_rule.ssh_vm0.id
}