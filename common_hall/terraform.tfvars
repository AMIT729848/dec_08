resource_groups = {
  rg1 = {
    name     = "rg_prod-03"
    location = "eastus"
  }
  rg2 = {
    name     = "rg_prod-04"
    location = "eastus2"
  }
}

vnet_groups = {
  vnet1 = {
    name                = "vnet_prod-03"
    address_space       = ["10.128.0.0/16"]
    location            = "eastus"
    resource_group_name = "rg_prod-03"
  }
  vnet2 = {
    name                = "vnet_prod-04"
    address_space       = ["10.144.0.0/16"]
    location            = "eastus2"
    resource_group_name = "rg_prod-03"
  }
}

storages = {
  storage1 = {
    name                     = "storage211032"
    resource_group_name      = "rg_prod-03"
    location                 = "eastus"
    account_tier             = "Standard"
    account_replication_type = "GRS"
  }
  storage2 = {
    name                     = "storage211033"
    resource_group_name      = "rg_prod-03"
    location                 = "eastus2"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }
}

subnet_groups = {
  subnet1 = {
    name                 = "subnet_prod-03"
    resource_group_name  = "rg_prod-03"
    virtual_network_name = "vnet_prod-03"
    address_prefixes     = ["10.128.1.0/24"]
  }
  subnet2 = {
    name                 = "subnet_prod-04"
    resource_group_name  = "rg_prod-03"
    virtual_network_name = "vnet_prod-03"
    address_prefixes     = ["10.128.2.0/24"]
  }
}