variable "storage_sync_cloud_endpoints" {
  description = <<EOT
Map of storage_sync_cloud_endpoints, attributes below
Required:
    - file_share_name
    - name
    - storage_account_id
    - storage_sync_group_id
Optional:
    - storage_account_tenant_id
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    file_share_name           = string
    name                      = string
    storage_account_id        = string
    storage_sync_group_id     = string
    storage_account_tenant_id = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.storage_sync_cloud_endpoints : (
        can(regex("^[0-9a-zA-Z-_. ]*[0-9a-zA-Z-_]$", v.name))
      )
    ])
    error_message = "can only consist of letters, numbers, spaces, and any of the following characters: '.-_' and that does not end with characters: '. '"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_sync_cloud_endpoints : (
        can(regex("^(/[^/]+/[^/]+)+$", v.storage_sync_group_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_sync_cloud_endpoints : (
        (can(regex("^[0-9a-z-]+$", v.file_share_name))) && (length(v.file_share_name) >= 3 && length(v.file_share_name) <= 63) && (!can(regex("^-", v.file_share_name))) && (!can(regex("[-]{2,}", v.file_share_name)))
      )
    ])
    error_message = "all of: only lowercase alphanumeric characters and hyphens allowed; must be between 3 and 63 characters; cannot begin with a hyphen; does not allow consecutive hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_sync_cloud_endpoints : (
        can(regex("^(/[^/]+/[^/]+)+$", v.storage_account_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_sync_cloud_endpoints : (
        v.storage_account_tenant_id == null || (can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.storage_account_tenant_id)))
      )
    ])
    error_message = "must be a valid UUID"
  }
}

