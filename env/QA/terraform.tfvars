RGS = {
  RG1 = {
    name     = "qa-rg"
    location = "East US"
  }
}

VNETS = {
  VNET1 = {
    name                = "qa-vnet"
    location            = "East US"
    resource_group_name = "qa-rg"
    address_space       = ["10.45.0.0/16"]
  }
}

SNETS = {
  SNET1 = {
    name                 = "qa-subnet"
    resource_group_name  = "qa-rg"
    virtual_network_name = "qa-vnet"
    address_prefixes     = ["10.45.45.0/24"]
  }
}

pips = {
  pip1 = {
    name                = "qa-vm-pip"
    location            = "East US"
    resource_group_name = "qa-rg"
    allocation_method   = "Static"
  }
}

VMS = {
  vm1 = {
    nic_name             = "qa-vm-nic"
    subnet_name          = "qa-subnet"
    virtual_network_name = "qa-vnet"
    pip_name             = "qa-vm-pip"
    location             = "East US"
    resource_group_name  = "qa-rg"
    vm_name              = "qa-linux-vm"
    vm_size              = "Standard_D2s_v5"
    os_disk_name         = "qa-linux-vm-osdisk"

    image = {
      publisher = "Canonical"
      offer     = "ubuntu-24_04-lts"
      sku       = "server"
      version   = "latest"
    }

    os = {
      computer_name  = "qalinuxvm"
      admin_username = "azureuser"
    }
  }
}
