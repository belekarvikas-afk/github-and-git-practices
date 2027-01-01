common_tags = {
  environment = "prod01"
  managed_by  = "terraform"
  project     = "nextops"
}

resource_groups = {
  app = {
    name     = "rg-nextops-prod01-01"
    location = "Central India"
  }
  net = {
    name     = "rg-nextops-net-prod01-01"
    location = "Central India"
  }
}

vnets = {
  core = {
    name          = "vnet-nextops-prod01-01"
    rg_key        = "net"
    address_space = ["10.2.0.0/16"]
  }
}

subnets = {
  web = {
    name             = "snet-web-prod01-01"
    rg_key           = "net"
    vnet_key         = "core"
    address_prefixes = ["10.2.1.0/24"]
  }
  app = {
    name             = "snet-app-prod01-01"
    rg_key           = "net"
    vnet_key         = "core"
    address_prefixes = ["10.2.2.0/24"]
  }
}

linux_vms = {
  web01 = {
    name                         = "vm-web-prod01-01"
    rg_key                       = "app"
    subnet_key                   = "web"
    size                         = "Standard_D2s_v3"
    os_disk_storage_account_type = "Premium_LRS"
    admin_username               = "azureuser"
    # Replace with your actual SSH public key before applying
    ssh_public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQExampleKeyReplaceMe"
  }
}
