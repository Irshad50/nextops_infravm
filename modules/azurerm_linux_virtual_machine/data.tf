data "azurerm_subnet" "subnet" {
  for_each = var.vms

  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}

data "azurerm_public_ip" "pip" {
  for_each = var.vms

  name                = each.value.public_ip_name
  resource_group_name = each.value.resource_group_name
}

data "azurerm_network_security_group" "nsg" {
  for_each = var.vms

  name                = each.value.network_security_group_name
  resource_group_name = each.value.resource_group_name
}

# data "azurerm_key_vault" "kv" {
#   for_each = var.vms

#   name                = each.value.key_vault_name
#   resource_group_name = each.value.resource_group_name
# }

# data "azurerm_key_vault_secret" "vm_password" {
#   for_each = var.vms

#   name         = each.value.key_vault_secret_name
#   key_vault_id = data.azurerm_key_vault.kv[each.key].id
# }