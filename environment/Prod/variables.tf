variable "common_tags" {
  description = "Common tags applied to all resources in this environment."
  type        = map(string)
  default     = {}
}

variable "resource_groups" {
  description = "Map of resource groups to provision."
  type = map(object({
    name     = string
    location = string
    tags     = optional(map(string), {})
  }))
}

variable "vnets" {
  description = "Map of virtual networks referencing a resource group key."
  type = map(object({
    name          = string
    rg_key        = string
    address_space = list(string)
    dns_servers   = optional(list(string), [])
    tags          = optional(map(string), {})
  }))
}

variable "subnets" {
  description = "Map of subnets referencing a resource group key and vnet key."
  type = map(object({
    name              = string
    rg_key            = string
    vnet_key          = string
    address_prefixes  = list(string)
    service_endpoints = optional(list(string), [])
  }))
}

variable "linux_vms" {
  description = "Map of Linux VMs referencing a resource group key and subnet key."
  type = map(object({
    name                         = string
    rg_key                       = string
    subnet_key                   = string
    size                         = optional(string, "Standard_D2s_v3")
    admin_username               = optional(string, "azureuser")
    ssh_public_key               = string
    os_disk_caching              = optional(string, "ReadWrite")
    os_disk_storage_account_type = optional(string, "Premium_LRS")
    tags                         = optional(map(string), {})
  }))
}
