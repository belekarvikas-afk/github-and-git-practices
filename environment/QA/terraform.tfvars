common_tags = {
  environment = "qa"
  managed_by  = "terraform"
  project     = "nextops"
}

resource_groups = {
  app = {
    name     = "rg-nextops-qa-01"
    location = "Central India"
  }
  net = {
    name     = "rg-nextops-net-qa-01"
    location = "Central India"
  }
}

vnets = {
  core = {
    name          = "vnet-nextops-qa-01"
    rg_key        = "net"
    address_space = ["10.1.0.0/16"]
  }
}

subnets = {
  web = {
    name             = "snet-web-qa-01"
    rg_key           = "net"
    vnet_key         = "core"
    address_prefixes = ["10.1.1.0/24"]
  }
  app = {
    name             = "snet-app-qa-01"
    rg_key           = "net"
    vnet_key         = "core"
    address_prefixes = ["10.1.2.0/24"]
  }
}

linux_vms = {
  web01 = {
    name           = "vm-web-qa-01"
    rg_key         = "app"
    subnet_key     = "web"
    size           = "Standard_B2s"
    admin_username = "azureuser"
    # Replace with your actual SSH public key before applying
    ssh_public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQExampleKeyReplaceMe"
  }
}
