RGS = {
  RG1 = {
    name     = "dev-rg"
    location = "East US"
  }
}

VNETS = {
  VNET1 = {
    name                = "dev-vnet"
    location            = "East US"
    resource_group_name = "dev-rg"
    address_space       = ["10.44.0.0/16"]
  }
}

SNETS = {
  SNET1 = {
    name                 = "dev-subnet"
    resource_group_name  = "dev-rg"
    virtual_network_name = "dev-vnet"
    address_prefixes     = ["10.44.44.0/24"]
  }
}

pips = {
  pip1 = {
    name                = "dev-vm-pip"
    location            = "East US"
    resource_group_name = "dev-rg"
    allocation_method   = "Static"
  }
}

storage_accounts = {
  storage1 = {
    name                     = "rambirvats51devstg"
    resource_group_name      = "dev-rg"
    location                 = "East US"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }
}

storage_containers = {
  container1 = {
    name                  = "dev-container"
    storage_account_key   = "storage1"
    container_access_type = "private"
  }
}

VMS = {
  vm1 = {
    nic_name             = "dev-vm-nic"
    subnet_name          = "dev-subnet"
    virtual_network_name = "dev-vnet"
    pip_name             = "dev-vm-pip"
    location             = "East US"
    resource_group_name  = "dev-rg"
    vm_name              = "dev-linux-vm"
    vm_size              = "Standard_D2nls_v6"
    os_disk_name         = "dev-linux-vm-osdisk"

    image = {
      publisher = "Canonical"
      offer     = "ubuntu-24_04-lts"
      sku       = "server"
      version   = "latest"
    }

    os = {
      computer_name  = "devlinuxvm"
      admin_username = "azureuser"
    }
  }
}