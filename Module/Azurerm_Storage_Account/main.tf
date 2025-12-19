resource "azurerm_storage_account" "stg" {
  for_each                        = var.storage_accounts
  name                            = each.value.stg_name
  resource_group_name             = each.value.resource_group_name
  location                        = each.value.location
  account_tier                    = each.value.account_tier
  account_replication_type        = each.value.account_replication_type
  public_network_access_enabled   = each.value.public_network_access_enabled
  default_to_oauth_authentication = each.value.default_to_oauth_authentication
  nfsv3_enabled                   = each.value.nfsv3_enabled

  tags = each.value.tags
}
