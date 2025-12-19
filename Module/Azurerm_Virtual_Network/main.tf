resource "azurerm_virtual_network" "vnet" {
    for_each = var.virtual_networks
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  address_space       = each.value.address_space
  private_endpoint_vnet_policies = each.value.private_endpoint_vnet_policies

  dynamic "subnet" {
    for_each = var.virtual_networks[each.key].subnet
    content {
      name             = subnet.value.name
      address_prefixes = subnet.value.address_prefixes
    }
  }

}