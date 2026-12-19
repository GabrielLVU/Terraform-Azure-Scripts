module "app_dev" {
  source         = "./modules/web-app"
  environment    = "dev"
  location       = var.location
  address_space  = ["10.10.0.0/16"]
  subnet_prefix  = ["10.10.1.0/24"]
  vm_size        = "Standard_D2a_v4"
  admin_password = var.admin_password
}

module "app_prod" {
  source         = "./modules/web-app"
  environment    = "prod"
  location       = var.location
  address_space  = ["10.20.0.0/16"]
  subnet_prefix  = ["10.20.1.0/24"]
  vm_size        = "Standard_D2a_v4"
  admin_password = var.admin_password
}