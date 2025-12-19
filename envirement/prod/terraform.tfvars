rg_set = {
  rg1 = {
    name       = "prod-rg"
    location   = "japaneast"
    managed_by = "tausif"
  }

}
STG = {
  stg1 = {
    name                     = "tauseefstg001"
    resource_group_name      = "prod-rg"
    location                 = "japaneast"
    account_tier             = "Standard"
    account_replication_type = "LRS"
    tags = {
      environment = "production"
      owner       = "storage-team"
    }
  }

}
nsgs = {
  nsg1 = {
    name                = "prod-nsg"
    location            = "japaneast"
    resource_group_name = "prod-rg"
  }

}
vnets = {
  vnet1 = {
    name                = "prod-vnet"
    location            = "japaneast"
    resource_group_name = "prod-rg"
    address_space       = ["10.0.0.0/16"]
    subnets = [
      {
        name           = "subnet"
        address_prefix = "10.0.1.0/24"
      }
    ]
  }

}
# subnets = {
#   subnet1 = {
#     name = "prod-subnet"
#     resource_group_name = "prod-rg"
#     virtual_network_name = "prod-vnet"
#     address_prefixes = ["10.0.1.0/24"]  
#   }
# }

pips = {
  pip1 = {
    name                = "prod-public-ip"
    resource_group_name = "prod-rg"
    location            = "japaneast"
    allocation_method   = "Static"
    tags = {
      environment = "production"
      owner       = "network-team"
    }
  }
}


kvaults = {
  kvault1 = {
    name                       = "tauseefkeyvault"
    location                   = "japaneast"
    resource_group_name        = "prod-rg"
    tenant_id                  = "891eb49a-9bba-4afe-86d5-ebd90e79c0cc"
    sku_name                   = "standard"
    soft_delete_enabled        = true
    soft_delete_retention_days = 7
    purge_protection_enabled   = true
    tags = {
      environment = "production"
      owner       = "security-team"
    }
  }
}


secret = {
  secret1 = {
    name         = "adminusername"
    value        = "tauseefvmuser"
    key_vault_id = "kvault1" # MAP KEY — FIXED
  }

  admin_password = { # ← THIS KEY MATTERS
    name         = "adminpassword"
    value        = "Tauseef@123"
    key_vault_id = "kvault1" # MAP KEY — FIXED
  }
}



vms = {
  vm1 = {
    nic_name                        = "prod-nic"
    vm_name                         = "prod-vm"
    resource_group_name             = "prod-rg"
    location                        = "japaneast"
    size                            = "Standard_D11_v2"
    admin_username                  = "secret1"        # REFERENCE SECRET NAME
    admin_password                  = "admin_password" # REFERENCE SECRET NAME
    disable_password_authentication = false
    public_ip_name                  = "prod-public-ip"
    vnet_name                       = "prod-vnet"
    subnet_name                     = "prod-subnet"
    network_interface_ids           = []
    os_disk = {
      caching              = "ReadWrite"
      storage_account_type = "Standard_LRS"
    }

    source_image_reference = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts"
      version   = "latest"
    }
    tags = {
      environment = "production"
      owner       = "compute-team"
    }
  }


  vm2 = {
    nic_name                        = "prod-nic"
    vm_name                         = "prod-vm1"
    resource_group_name             = "prod-rg"
    location                        = "japaneast"
    size                            = "Standard_D11_v2"
    admin_username                  = "secret1"        # REFERENCE SECRET NAME
    admin_password                  = "admin_password" # REFERENCE SECRET NAME
    disable_password_authentication = false
    public_ip_name                  = "prod-public-ip"
    vnet_name                       = "prod-vnet"
    subnet_name                     = "prod-subnet"
    network_interface_ids           = []
    os_disk = {
      caching              = "ReadWrite"
      storage_account_type = "Standard_LRS"
    }

    source_image_reference = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts"
      version   = "latest"
    }
    tags = {
      environment = "production"
      owner       = "compute-team"
    }
  }
}

sql_servers = {
  sql1 = {
    name                         = "tauseef-sqlserver"
    resource_group_name          = "prod-rg"
    location                     = "eastus"
    version                      = "12.0"
    administrator_login          = "sqladmin"
    administrator_login_password = "admin_password" # ← KEY
  }
}

sql_databases = {
  db1 = {
    name        = "prod-db"
    server_key  = "sql1"
    sku_name    = "GP_Gen5_2"
    max_size_gb = 10
  }
}

firewall_rules = {
  rule1 = {
    name       = "allow-all"
    start_ip   = "0.0.0.0"
    end_ip     = "255.255.255.255"
    server_key = "sql1"
  }
}

aks_cluster = {
  aks1 = {
    name                = "prod_aks"
    location            = "japaneast"
    resource_group_name = "prod-rg"
    dns_prefix          = "prodaks"
    identity_type       = "SystemAssigned"

    node_pool = {
      name       = "agentpool"
      node_count = 3
      vm_size    = "Standard_DS2_v2"
    }

    tags = {
      environment = "production"
      owner       = "tauseef"
    }
  }
}




