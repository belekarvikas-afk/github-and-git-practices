variable "vnets" {
  description = "Map of Azure Virtual Networks to create."
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
    dns_servers         = optional(list(string), [])
    tags                = optional(map(string), {})
  }))
  default = {}

  validation {
    condition     = alltrue([for k, v in var.vnets : length(v.address_space) > 0])
    error_message = "Each virtual network must specify at least one CIDR block in address_space."
  }
}
