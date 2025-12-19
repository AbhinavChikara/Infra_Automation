

variable "virtual_machines" {
  type = map(object(
    {
      nic_name             = string
      subnet_name          = string
      virtual_network_name = string
      pip_name             = string
      name                 = string
      resource_group_name  = string
      location             = string
      size                 = string
      admin_username       = string
      ip_configurations = list(object({
        name                          = string
        subnet_id                     = string
        private_ip_address_allocation = string
      }))
  }))
}
