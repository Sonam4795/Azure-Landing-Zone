rg = {
  rg1 = {
    name     = "pinki"
    location = "centralindia"
  }
  rg2 = {
    name     = "dev-rg2"
    location = "centralindia"

  }
}

vnet = {
  vnet1 = {
    name                = "chhotu"
    location            = "centralindia"
    resource_group_name = "pinki"
    address_space       = ["10.0.0.0/16"]
  }
}
subnet = {
  subnet1 = {
    name                 = "sona_sbn"
    resource_group_name  = "pinki"
    virtual_network_name = "chhotu"
    address_prefixes     = ["10.0.1.0/24"]
  }
  subnet2 = {
    name                 = "sonam_sbn"
    resource_group_name  = "pinki"
    virtual_network_name = "chhotu"
    address_prefixes     = ["10.0.2.0/24"]
  }
  # subnet3 = {
  #   name                 = "sonamp_sbn"
  #   resource_group_name  = "chinki"
  #   virtual_network_name = "chhotu"
  #   address_prefixes     = ["10.0.3.0/24"]
  # }
  # subnet4 = {
  #   name = "AzureBastionSubnet"
  #   resource_group_name  = "chinki"
  #   virtual_network_name = "chhotu"
  #   address_prefixes     = ["10.0.4.0/24"]
  # }
}
pip = {
  pip1 = {
    name                = "nana"
    location            = "centralindia"
    resource_group_name = "pinki"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
  pip2 = {
    name                = "nani"
    location            = "centralindia"
    resource_group_name = "pinki"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
  #   # pip3 = {
  #   #     name = "nanu"
  #   #     location = "west us"
  #   #     resource_group_name = "chinki"
  #   #     allocation_method = "Static"
  #   #     sku = "Standard"
  # }
}


nic = {
  nic1 = {
    name                 = "kaka"
    location             = "centralindia"
    resource_group_name  = "pinki"
    virtual_network_name = "chhotu"
    subnet_name          = "sona_sbn"
    pip_name             = "nana"
  }
  nic2 = {
    name                 = "papa"
    location             = "centralindia"
    resource_group_name  = "pinki"
    virtual_network_name = "chhotu"
    subnet_name          = "sonam_sbn"
    pip_name             = "nani"
  }
  # nic3 = {
  #   name                 = "chacha"
  #   location             = "west us"
  #   resource_group_name  = "chinki"
  #   virtual_network_name = "chhotu"
  #   subnet_name          = "sonamp_sbn"
  # }

}
vm = {
  vm1 = {
    name                 = "frontendvm"
    resource_group_name  = "pinki"
    location             = "centralindia"
    size                 = "Standard_B2s_v2"
    admin_username       = "username"
    admin_password       = "password"
    nic_name             = "kaka"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
    publisher            = "Canonical"
    offer                = "0001-com-ubuntu-server-jammy"
    sku                  = "22_04-lts"
    version              = "latest"
    pip_name             = "nana"
    virtual_network_name = "chhotu"
    subnet_name          = "sona_sbn"
    nsg_name             = "namahnsg"
    keyvault_name        = "sonamkv1"
  }

  vm2 = {
    name                 = "backendvm"
    resource_group_name  = "pinki"
    location             = "centralindia"
    size                 = "Standard_B2s_v2"
    admin_username       = "username1"
    admin_password       = "password1"
    nic_name             = "papa"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
    publisher            = "Canonical"
    offer                = "0001-com-ubuntu-server-jammy"
    sku                  = "22_04-lts"
    version              = "latest"
    pip_name             = "nana"
    virtual_network_name = "chhotu"
    subnet_name          = "sonam_sbn"
    nsg_name             = "namahnsg1"
    keyvault_name        = "sonamkv1"

  }
}

nsg = {
  nsg1 = {
    name                 = "namahnsg"
    location             = "centralindia"
    resource_group_name  = "pinki"
    nic_name             = "kaka"
    virtual_network_name = "chhotu"
    subnet_name          = "sona_sbn"


  }

  nsg2 = {
    name                 = "namahnsg1"
    location             = "centralindia"
    resource_group_name  = "pinki"
    nic_name             = "papa"
    virtual_network_name = "chhotu"
    subnet_name          = "sonam_sbn"
  }
}




# bastion = {


#   bastion1 = {
#     name                 = "AzureBastionSubnet"
#     location             = "west us"
#     resource_group_name  = "chinki"
#     subnet_name          = "AzureBastionSubnet"
#     pip_name             = "nanu"
#     virtual_network_name = "chhotu"
#   }
# }
# sql_server = {
#   sql_server1 = {
#     name                         = "axionsqlserver12"
#     resource_group_name          = "pinki"
#     location                     = "centralindia"
#     version                      = "12.0"
#     administrator_login          = "mradministrator"
#     administrator_login_password = "thisIsDog11"
#     db_name                      = "mydbsql"


#   }
# }
# keyvault = {
#   keyvault1 = {
#     name                = "sonamkv1"
#     location            = "centralindia"
#     resource_group_name = "pinki"
#   }
# }




    