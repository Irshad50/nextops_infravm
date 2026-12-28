rgs = {
  qa = {
    name     = "rg-nextops-qa"
    location = "centralindia"
  }
}

virtual_networks = {
  qa = {
    name                = "vnet-nextops-qa"
    location            = "centralindia"
    resource_group_name = "rg-nextops-qa"
    address_space       = ["10.10.0.0/16"]
  }
}

subnets = {
  qa = {
    name                 = "snet-nextops-qa"
    resource_group_name  = "rg-nextops-qa"
    virtual_network_name = "vnet-nextops-qa"
    address_prefixes     = ["10.10.1.0/24"]
  }
}

nsgs = {
  qa = {
    name                = "nsg-nextops-qa"
    location            = "centralindia"
    resource_group_name = "rg-nextops-qa"
    # Replace with your actual public IP/CIDR; 203.0.113.0/24 is documentation-only.
    ssh_source_cidr = "203.0.113.11/32"
  }
}

public_ips = {
  pip2 = {
    name                = "backend_pip"
    resource_group_name = "rg-nextops-qa"
    location            = "centralindia"
    allocation_method   = "Static"
  }
}

# key_vaults = {
#   qa = {
#     name                = "kv-spiderman12-qa"
#     location            = "centralindia"
#     resource_group_name = "rg-nextops-qa"
#     secret_name         = "vm-admin-password"
#   }
# }

vms = {
  qa = {
    name                        = "vm-nextops-qa"
    location                    = "centralindia"
    resource_group_name         = "rg-nextops-qa"
    virtual_network_name        = "vnet-nextops-qa"
    network_interface_name      = "nic-nextops-qa"
    subnet_name                 = "snet-nextops-qa"
    network_security_group_name = "nsg-nextops-qa"
    public_ip_name              = "backend_pip"
    admin_password                    = "Aqsair@9150"
    size                        = "Standard_D2als_v6"
    admin_username              = "azureadmin"
  }
}