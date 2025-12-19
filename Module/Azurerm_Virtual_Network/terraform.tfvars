virtual_networks = {
  vnet1 = {
    name                = "vnet_chikara1"
    location            = "centralindia"
    resource_group_name = "rg_chikara1"
    address_space       = ["10.0.0.0/16"]
    private_endpoint_vnet_policies = "Disabled"
    subnet = [
      {
        name             = "subnet_chikara1"
        address_prefixes = ["10.0.1.0/24"]
      }
    ]}
}