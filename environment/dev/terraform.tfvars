rgs = {
  dev = {
    name     = "rg-nextops-dev"
    location = "centralindia"
  }
}

virtual_networks = {
  dev = {
    name                = "vnet-nextops-dev"
    location            = "centralindia"
    resource_group_name = "rg-nextops-dev"
    address_space       = ["10.10.0.0/16"]
  }
}

subnets = {
  dev = {
    name                 = "snet-nextops-dev"
    resource_group_name  = "rg-nextops-dev"
    virtual_network_name = "vnet-nextops-dev"
    address_prefixes     = ["10.10.1.0/24"]
  }
}

nsgs = {
  dev = {
    name                = "nsg-nextops-dev"
    location            = "centralindia"
    resource_group_name = "rg-nextops-dev"
    # Replace with your actual public IP/CIDR; 203.0.113.0/24 is documentation-only.
    ssh_source_cidr = "203.0.113.11/32"
  }
}

public_ips = {
  pip2 = {
    name                = "backend_pip"
    resource_group_name = "rg-nextops-dev"
    location            = "centralindia"
    allocation_method   = "Static"
  }
}

# key_vaults = {
#   dev = {
#     name                = "kv-spiderman12-dev"
#     location            = "centralindia"
#     resource_group_name = "rg-nextops-dev"
#     secret_name         = "vm-admin-password"
#   }
# }

vms = {
  dev = {
    name                        = "vm-nextops-dev"
    location                    = "centralindia"
    resource_group_name         = "rg-nextops-dev"
    virtual_network_name        = "vnet-nextops-dev"
    network_interface_name      = "nic-nextops-dev"
    subnet_name                 = "snet-nextops-dev"
    network_security_group_name = "nsg-nextops-dev"
    public_ip_name              = "backend_pip"
    admin_password                    = "Aqsair@9150"
    size                        = "Standard_D2als_v6"
    admin_username              = "azureadmin"
  }
}