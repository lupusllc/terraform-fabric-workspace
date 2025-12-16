### Defaults

### Required

### Dependencies

variable "fabric_capacities" {
  default     = {} # Defaults to an empty map.
  description = "Needed to get the unique capacity ID, not be confused with the Azure Resource ID."
  nullable    = false # This will treat null values as unset, which will allow for use of defaults.
  type        = map(any)
}

### Resources

variable "fabric_workspaces" {
  default     = [] # Defaults to an empty list.
  description = "Fabric Workspaces."
  nullable    = false # This will treat null values as unset, which will allow for use of defaults.
  type = list(object({
    ### Basic

    capacity_name = optional(string, null) # The fabric capacity name, used to lookup the capacity ID.
    capacity_id   = optional(string, null) # The capacity ID, not be confused with the Azure Resource ID.
    description   = optional(string, null)
    display_name  = string
    identity = optional(object({
      type = optional(string, "SystemAssigned") # System assigned is the only option for now. Defaults to SystemAssigned.
    }), null)

    ###### Role Assignments

    # This allows role assignments to be assigned as part of this module, since scope is already known.
    role_assignments = optional(any, [])
  }))
}
