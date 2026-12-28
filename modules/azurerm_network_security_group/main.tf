resource "azurerm_network_security_group" "nsg" {
  for_each = var.nsgs

  name                = each.value.name
  location            = each.value.location
  resource_group_name = data.azurerm_resource_group.rg[each.key].name

  dynamic "security_rule" {
    for_each = each.value.ssh_source_cidr == null ? [] : [each.value.ssh_source_cidr]

    content {
      name                       = "allow-ssh-from-configured-cidr"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "22"
      source_address_prefix      = security_rule.value
      destination_address_prefix = "*"
    }
  }
}
