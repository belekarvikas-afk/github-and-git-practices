common_tags = {
  environment = "dev"
  managed_by  = "terraform"
  project     = "nextops"
}

resource_groups = {
  app = {
    name     = "rg-nextops-dev-01"
    location = "Central India"
  }
  net = {
    name     = "rg-nextops-net-dev-01"
    location = "Central India"
  }
}

vnets = {
  core = {
    name          = "vnet-nextops-dev-01"
    rg_key        = "net"
    address_space = ["10.0.0.0/16"]
  }
}

subnets = {
  web = {
    name             = "snet-web-dev-01"
    rg_key           = "net"
    vnet_key         = "core"
    address_prefixes = ["10.0.1.0/24"]
  }
  app = {
    name             = "snet-app-dev-01"
    rg_key           = "net"
    vnet_key         = "core"
    address_prefixes = ["10.0.2.0/24"]
  }
}

linux_vms = {
  web01 = {
    name           = "vm-web-dev-01"
    rg_key         = "app"
    subnet_key     = "web"
    size           = "Standard_B1s"
    admin_username = "azureuser"
    # Replace with your actual SSH public key before applying
    ssh_public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQExampleKeyReplaceMe"
  }
}
