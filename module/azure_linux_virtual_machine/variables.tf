variable "linux_vms" {
  description = "Map of Azure Linux Virtual Machines and their NICs to create."
  type = map(object({
    name                         = string
    location                     = string
    resource_group_name          = string
    subnet_id                    = string
    size                         = optional(string, "Standard_B1s")
    admin_username               = optional(string, "azureuser")
    ssh_public_key               = string
    os_disk_caching              = optional(string, "ReadWrite")
    os_disk_storage_account_type = optional(string, "Standard_LRS")
    source_image_reference = optional(object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
      }), {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts"
      version   = "latest"
    })
    tags = optional(map(string), {})
  }))
  default = {}
}
