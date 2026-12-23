variable "storage_accounts" {
  type = map(object({
    name                     = string
    resource_group_name      = string
    location                 = string
    account_tier             = string
    account_replication_type = string
  }))
}

variable "containers" {
  type = map(object({
    name                  = string
    storage_account_key   = string
    container_access_type = string
  }))
}
