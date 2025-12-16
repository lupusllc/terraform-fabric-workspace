# Helps to combine data, easier debug and remove complexity in the main resource.

locals {
  fabric_workspaces_list = [
    for index, settings in var.fabric_workspaces : {
      # Most will try and use key/value settings first, then try applicable defaults and then null as a last resort.

      ### Basic

      # If capacity_name is provided, try and get the display name from the fabric_capacities map, otherwise use capacity_name directly.
      capacity_name = settings.capacity_id != null ? try(var.fabric_capacities[settings.capacity_name].display_name, settings.capacity_name) : settings.capacity_name
      # If capacity_id is provided, use it directly.
      capacity_id = settings.capacity_id != null ? settings.capacity_id : (
        # Otherwise, if capacity_name is provided, lookup the capacity ID from the provided fabric_capacities map. Null if neither were provided.
        settings.capacity_name != null ? var.fabric_capacities[settings.capacity_name].id : null
      )
      description  = settings.description
      display_name = settings.display_name
      index        = index # Added in case it's ever needed, since for_each/for loops don't have inherent indexes.
      identity     = settings.identity

      ###### Role Assignments

      role_assignments = settings.role_assignments
    }
  ]

  # Used to create unique id for for_each loops, as just using the name may not be unique.
  fabric_workspaces = {
    for index, settings in local.fabric_workspaces_list :
    # Use capacity_name, if provided, with display_name.
    settings.capacity_name != null ? "${settings.capacity_name}>${settings.display_name}" : (
      # Otherwise, use capacity_id, if provided, with display_name. Otherwise just use display_name.
      settings.capacity_id != null ? "${settings.capacity_id}>${settings.display_name}" : settings.display_name
    ) => settings
  }

  # Used to create unique id for for_each loops, as just using the name may not be unique.
  role_assignments = {
    for index, settings in local.fabric_workspaces_list :
    # Use capacity_name, if provided, with display_name.
    settings.capacity_name != null ? "${settings.capacity_name}>${settings.display_name}" : (
      # Otherwise, use capacity_id, if provided, with display_name. Otherwise just use display_name.
      settings.capacity_id != null ? "${settings.capacity_id}>${settings.display_name}" : settings.display_name
    ) => settings.role_assignments if length(settings.role_assignments) > 0 # Filters out any empty role assignment lists.
  }
}
