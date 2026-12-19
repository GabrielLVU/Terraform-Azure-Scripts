resource "azurerm_resource_group" "hub" {
  location = var.location
  name     = "rg-${local.prefix}-hub"
  tags     = local.common_tags
}

resource "azurerm_resource_group" "spoke" {
  location = var.location
  name     = "rg-${local.prefix}-spoke"
  tags     = local.common_tags
}

