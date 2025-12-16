output "fabric_workspaces" {
  description = "The fabric workspaces."
  value       = fabric_workspace.this
}

output "fabric_workspace_role_assignments" {
  description = "The fabric workspace role assignments."
  value = merge(
    [
      for name, results in module.lupus_fabric_workspace_role_assignment : results.fabric_workspace_role_assignments
    ]... # Unpack the list of lists into a single list.
  )
}

### Debug Only

output "var_fabric_workspaces" {
  value = var.fabric_workspaces
}

output "local_fabric_workspaces" {
  value = local.fabric_workspaces
}

output "local_fabric_workspace_role_assignments" {
  value = local.role_assignments
}

output "fabric_workspace_var_fabric_capacities" {
  value = var.fabric_capacities
}
