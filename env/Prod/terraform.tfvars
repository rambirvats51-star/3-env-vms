RGS = {
  RG1 = {
    name     = "prod-rg"
    location = "East US"
  }
}

VNETS = {
  VNET1 = {
    name                = "prod-vnet"
    location            = "East US"
    resource_group_name = "prod-rg"
    address_space       = ["10.46.0.0/16"]
  }
}

SNETS = {
  SNET1 = {
    name                 = "prod-subnet"
    resource_group_name  = "prod-rg"
    virtual_network_name = "prod-vnet"
    address_prefixes     = ["10.46.46.0/24"]
  }
}

pips = {
  pip1 = {
    name                = "prod-vm-pip"
    location            = "East US"
    resource_group_name = "prod-rg"
    allocation_method   = "Static"
  }
}

VMS = {
  vm1 = {
    nic_name             = "prod-vm-nic"
    subnet_name          = "prod-subnet"
    virtual_network_name = "prod-vnet"
    pip_name             = "prod-vm-pip"
    location             = "East US"
    resource_group_name  = "prod-rg"
    vm_name              = "prod-linux-vm"
    vm_size              = "Standard_D2s_v5"
    os_disk_name         = "prod-linux-vm-osdisk"

    image = {
      publisher = "Canonical"
      offer     = "ubuntu-24_04-lts"
      sku       = "server"
      version   = "latest"
    }

    os = {
      computer_name  = "prodlinuxvm"
      admin_username = "azureuser"
    }
  }
}
