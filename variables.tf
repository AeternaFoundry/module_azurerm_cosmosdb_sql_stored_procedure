variable "cosmosdb_sql_stored_procedures" {
  description = <<EOT
Map of cosmosdb_sql_stored_procedures, attributes below
Required:
    - account_name
    - body
    - container_name
    - database_name
    - name
    - resource_group_name
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    account_name        = string
    body                = string
    container_name      = string
    database_name       = string
    name                = string
    resource_group_name = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_sql_stored_procedures : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_sql_stored_procedures : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_sql_stored_procedures : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_sql_stored_procedures : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_sql_stored_procedures : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_sql_stored_procedures : (
        can(regex("^[-a-z0-9]{3,50}$", v.account_name))
      )
    ])
    error_message = "must be 3 - 50 characters long, and contain only letters, numbers and hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_sql_stored_procedures : (
        length(v.body) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_sql_stored_procedures : (
        length(v.container_name) >= 1 && length(v.container_name) <= 255
      )
    ])
    error_message = "must be between 1 and 255 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_sql_stored_procedures : (
        length(v.database_name) >= 1 && length(v.database_name) <= 255
      )
    ])
    error_message = "must be between 1 and 255 characters"
  }
}

