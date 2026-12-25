module "workload" {
  source = "../../modules/workload"

  name                 = "app-qa"
  resource_group_name  = "rg-app-qa"
  location             = var.location
  address_space        = ["10.20.0.0/16"]
  subnet_prefix        = "10.20.1.0/24"
  admin_ssh_cidrs      = var.admin_ssh_cidrs
  vm_size              = "Standard_B2ms"
  admin_username       = "azureadmin"
  admin_ssh_public_key = var.admin_ssh_public_key
  tags = {
    environment = "qa"
    managed_by  = "terraform"
  }
}
