### Requirements:

terraform {
  required_providers {
    fabric = {
      source  = "microsoft/fabric"
      version = "~> 1.7.0" # Tested on this provider version, but will allow future patch versions.
    }
  }
  required_version = "~> 1.14.0" # Tested on this Terraform CLI version, but will allow future patch versions.
}

### Data:

### Resources:

resource "fabric_workspace" "this" {
  for_each = local.fabric_workspaces

  ### Basic

  capacity_id  = each.value.capacity_id
  description  = each.value.description
  display_name = each.value.display_name
  identity     = each.value.identity
}

##### Role Assignments

module "lupus_fabric_workspace_role_assignment" {
  source  = "lupusllc/workspace-role-assignment/fabric" # https://registry.terraform.io/modules/lupusllc/workspace-role-assignment/fabric/latest
  version = "0.0.1"
  for_each = local.role_assignments

  # For each role assignment, merge in the workspace ID and display name.
  fabric_workspace_role_assignments = [for role in each.value : merge(role, {
    workspace_display_name = fabric_workspace.this[each.key].display_name
    workspace_id           = fabric_workspace.this[each.key].id
    # Create a unique ID for each role assignment to prevent collision and issues with unknown until apply issues.
    unique_for_each_id = format("%s>%s>%s>%s", each.key, role.principal.id, try(role.principal.type, "Group"), role.role)
  })]
}
