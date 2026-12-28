rgs = {
  prod = {
    name     = "rg-nextops-prod"
    location = "centralindia"
  }
}

virtual_networks = {
  prod = {
    name                = "vnet-nextops-prod"
    location            = "centralindia"
    resource_group_name = "rg-nextops-prod"
    address_space       = ["10.10.0.0/16"]
  }
}

subnets = {
  prod = {
    name                 = "snet-nextops-prod"
    resource_group_name  = "rg-nextops-prod"
    virtual_network_name = "vnet-nextops-prod"
    address_prefixes     = ["10.10.1.0/24"]
  }
}

nsgs = {
  prod = {
    name                = "nsg-nextops-prod"
    location            = "centralindia"
    resource_group_name = "rg-nextops-prod"
    # Replace with your actual public IP/CIDR; 203.0.113.0/24 is documentation-only.
    ssh_source_cidr = "203.0.113.11/32"
  }
}

public_ips = {
  pip2 = {
    name                = "backend_pip"
    resource_group_name = "rg-nextops-prod"
    location            = "centralindia"
    allocation_method   = "Static"
  }
}

# key_vaults = {
#   prod = {
#     name                = "kv-spiderman12-prod"
#     location            = "centralindia"
#     resource_group_name = "rg-nextops-prod"
#     secret_name         = "vm-admin-password"
#   }
# }

vms = {
  prod = {
    name                        = "vm-nextops-prod"
    location                    = "centralindia"
    resource_group_name         = "rg-nextops-prod"
    virtual_network_name        = "vnet-nextops-prod"
    network_interface_name      = "nic-nextops-prod"
    subnet_name                 = "snet-nextops-prod"
    network_security_group_name = "nsg-nextops-prod"
    public_ip_name              = "backend_pip"
    admin_password                    = "Aqsair@9150"
    size                        = "Standard_D2als_v6"
    admin_username              = "azureadmin"
  }
}