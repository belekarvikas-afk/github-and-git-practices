output "linux_vms" {
  description = "Map of created Azure Linux Virtual Machines keyed by input map key."
  value = {
    for k, vm in azurerm_linux_virtual_machine.this : k => {
      id                   = vm.id
      name                 = vm.name
      private_ip_address   = vm.private_ip_address
      network_interface_id = azurerm_network_interface.this[k].id
    }
  }
}
