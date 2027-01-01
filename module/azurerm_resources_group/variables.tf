variable "resource_groups" {
  description = "Map of Azure Resource Groups to create."
  type = map(object({
    name     = string
    location = string
    tags     = optional(map(string), {})
  }))
  default = {}

  validation {
    condition     = alltrue([for k, v in var.resource_groups : length(trimspace(v.name)) > 0 && length(trimspace(v.location)) > 0])
    error_message = "Each resource group must have a non-empty name and location."
  }
}
