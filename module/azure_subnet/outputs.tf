output "subnets" {
  description = "Map of created Azure Subnets keyed by input map key."
  value = {
    for k, subnet in azurerm_subnet.this : k => {
      id                   = subnet.id
      name                 = subnet.name
      virtual_network_name = subnet.virtual_network_name
      resource_group_name  = subnet.resource_group_name
      address_prefixes     = subnet.address_prefixes
    }
  }
}
