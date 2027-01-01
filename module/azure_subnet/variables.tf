variable "subnets" {
  description = "Map of Azure Subnets to create."
  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
    service_endpoints    = optional(list(string), [])
  }))
  default = {}

  validation {
    condition     = alltrue([for k, v in var.subnets : length(v.address_prefixes) > 0])
    error_message = "Each subnet must specify at least one CIDR prefix in address_prefixes."
  }
}
