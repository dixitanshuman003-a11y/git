module "workload" {
  source = "../../modules/workload"

  name                 = "app-dev"
  resource_group_name  = "rg-app-dev"
  location             = var.location
  address_space        = ["10.10.0.0/16"]
  subnet_prefix        = "10.10.1.0/24"
  admin_ssh_cidrs      = var.admin_ssh_cidrs
  vm_size              = "Standard_B2s"
  admin_username       = "azureadmin"
  admin_ssh_public_key = var.admin_ssh_public_key
  tags = {
    environment = "dev"
    managed_by  = "terraform"
  }
}
