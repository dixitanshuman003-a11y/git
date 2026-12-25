module "workload" {
  source = "../../modules/workload"

  name                 = "app-prod"
  resource_group_name  = "rg-app-prod"
  location             = var.location
  address_space        = ["10.30.0.0/16"]
  subnet_prefix        = "10.30.1.0/24"
  admin_ssh_cidrs      = var.admin_ssh_cidrs
  vm_size              = "Standard_D2s_v5"
  admin_username       = "azureadmin"
  admin_ssh_public_key = var.admin_ssh_public_key
  tags = {
    environment = "prod"
    managed_by  = "terraform"
  }
}
