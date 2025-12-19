variable "storage_accounts" {
  type = map(object(
    {
      name                            = string
      resource_group_name             = string
      location                        = string
      account_tier                    = string
      account_replication_type        = string
      public_network_access_enabled   = optional(bool, false)
      default_to_oauth_authentication = optional(bool, false)
      nfsv3_enabled                   = optional(bool, false)
      tags                            = optional(map(string))
    }
  ))
}   
