variable "virtual_networks" {
  description = "A map of virtual networks to create"
  type = map(object(
    {
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
    private_endpoint_vnet_policies = optional(string, "Disabled")
    subnet            = optional(list(object(
        {
        name             = string
        address_prefixes = list(string)
        security_group   = optional(string)
        }
    )),[])
  }))
}