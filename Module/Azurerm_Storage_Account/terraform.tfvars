storage_accounts = {

  "stg1" = {
    name                            = "chikarastg1"
    resource_group_name             = "rg_chikara1"
    location                        = "centralindia"
    account_tier                    = "Standard"
    account_replication_type        = "LRS"
    public_network_access_enabled   = false
    default_to_oauth_authentication = false
    nfsv3_enabled                   = false
    tags = {
      environment = "production"
      project     = "project1"
    }
  }
}
