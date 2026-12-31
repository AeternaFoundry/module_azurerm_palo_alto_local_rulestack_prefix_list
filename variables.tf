variable "palo_alto_local_rulestack_prefix_lists" {
  description = <<EOT
Map of palo_alto_local_rulestack_prefix_lists, attributes below
Required:
    - name
    - prefix_list
    - rulestack_id
Optional:
    - audit_comment
    - description
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name          = string
    prefix_list   = list(string)
    rulestack_id  = string
    audit_comment = optional(string)
    description   = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.palo_alto_local_rulestack_prefix_lists : (
        (can(regex("^[a-zA-Z0-9-]{1,128}$", v.name))) && (!can(regex("^-|-$", v.name)))
      )
    ])
    error_message = "all of: may only contain alphanumeric characters and dashes, and must be between 1 and 128 characters in length; cannot start or end with a `-`"
  }
  validation {
    condition = alltrue([
      for k, v in var.palo_alto_local_rulestack_prefix_lists : (
        can(regex("^(/[^/]+/[^/]+)+$", v.rulestack_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

