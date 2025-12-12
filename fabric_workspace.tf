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
