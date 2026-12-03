variable "batch_applications" {
  description = <<EOT
Map of batch_applications, attributes below
Required:
    - account_name
    - name
    - resource_group_name
Optional:
    - allow_updates
    - default_version
    - display_name
EOT

  type = map(object({
    account_name        = string
    name                = string
    resource_group_name = string
    allow_updates       = optional(bool)
    default_version     = optional(string)
    display_name        = optional(string)
  }))
  validation {
    condition = alltrue([
      for k, v in var.batch_applications : (
        (can(regex("^[-_\\da-zA-Z]+$", v.name))) && (length(v.name) >= 1 && length(v.name) <= 64)
      )
    ])
    error_message = "all of: can contain any combination of alphanumeric characters, hyphens, and underscores; must be between 1 and 64 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.batch_applications : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.batch_applications : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.batch_applications : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.batch_applications : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.batch_applications : (
        (can(regex("^[a-z0-9]+$", v.account_name))) && (length(v.account_name) >= 3 && length(v.account_name) <= 24)
      )
    ])
    error_message = "all of: lowercase letters and numbers only are allowed; must be between 3 and 24 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.batch_applications : (
        v.default_version == null || ((can(regex("^[-._\\da-zA-Z]+$", v.default_version))) && (length(v.default_version) >= 1 && length(v.default_version) <= 64))
      )
    ])
    error_message = "all of: can contain any combination of alphanumeric characters, hyphens, underscores, and periods; must be between 1 and 64 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.batch_applications : (
        v.display_name == null || (length(v.display_name) >= 1 && length(v.display_name) <= 1024)
      )
    ])
    error_message = "must be between 1 and 1024 characters"
  }
}

