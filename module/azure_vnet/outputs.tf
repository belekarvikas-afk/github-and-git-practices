output "vnets" {
  description = "Map of created Azure Virtual Networks keyed by input map key."
  value = {
    for k, vnet in azurerm_virtual_network.this : k => {
      id                  = vnet.id
      name                = vnet.name
      location            = vnet.location
      resource_group_name = vnet.resource_group_name
      address_space       = vnet.address_space
    }
  }
}
