module "resource_group" {
  source = "../../modules/azurerm_resource_group"
  rgs    = var.rgs
}

module "virtual_network" {
  depends_on       = [module.resource_group]
  source           = "../../modules/azurerm_virtual_network"
  virtual_networks = var.virtual_networks
}

module "subnet" {
  depends_on = [module.virtual_network]
  source     = "../../modules/azurerm_subnet"
  subnets    = var.subnets
}

module "network_security_group" {
  depends_on = [module.resource_group]
  source     = "../../modules/azurerm_network_security_group"
  nsgs       = var.nsgs
}

module "public_ip" {
  depends_on = [module.resource_group]
  source     = "../../modules/azurerm_public_ip"
  public_ips = var.public_ips
}

# module "key_vault" {
#   depends_on = [module.resource_group]
#   source     = "../../modules/azurerm_key_vault"
#   key_vaults = var.key_vaults
# }

module "linux_virtual_machine" {
  depends_on = [module.subnet, module.network_security_group, module.public_ip]
  source     = "../../modules/azurerm_linux_virtual_machine"
  vms        = var.vms
}