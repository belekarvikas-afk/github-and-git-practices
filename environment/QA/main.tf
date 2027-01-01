module "resource_groups" {
  source = "../../module/azurerm_resources_group"

  resource_groups = {
    for k, v in var.resource_groups : k => {
      name     = v.name
      location = v.location
      tags     = merge(var.common_tags, v.tags)
    }
  }
}

module "vnets" {
  source = "../../module/azure_vnet"

  vnets = {
    for k, v in var.vnets : k => {
      name                = v.name
      location            = module.resource_groups.resource_groups[v.rg_key].location
      resource_group_name = module.resource_groups.resource_groups[v.rg_key].name
      address_space       = v.address_space
      dns_servers         = v.dns_servers
      tags                = merge(var.common_tags, v.tags)
    }
  }
}

module "subnets" {
  source = "../../module/azure_subnet"

  subnets = {
    for k, v in var.subnets : k => {
      name                 = v.name
      resource_group_name  = module.resource_groups.resource_groups[v.rg_key].name
      virtual_network_name = module.vnets.vnets[v.vnet_key].name
      address_prefixes     = v.address_prefixes
      service_endpoints    = v.service_endpoints
    }
  }
}

module "linux_vms" {
  source = "../../module/azure_linux_virtual_machine"

  linux_vms = {
    for k, v in var.linux_vms : k => {
      name                         = v.name
      location                     = module.resource_groups.resource_groups[v.rg_key].location
      resource_group_name          = module.resource_groups.resource_groups[v.rg_key].name
      subnet_id                    = module.subnets.subnets[v.subnet_key].id
      size                         = v.size
      admin_username               = v.admin_username
      ssh_public_key               = v.ssh_public_key
      os_disk_caching              = v.os_disk_caching
      os_disk_storage_account_type = v.os_disk_storage_account_type
      tags                         = merge(var.common_tags, v.tags)
    }
  }
}
