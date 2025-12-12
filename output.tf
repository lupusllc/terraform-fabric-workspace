output "fabric_workspaces" {
  description = "The fabric workspaces."
  value       = fabric_workspace.this
}

### Debug Only

output "var_fabric_workspaces" {
  value = var.fabric_workspaces
}

output "local_fabric_workspaces" {
  value = local.fabric_workspaces
}

output "fabric_workspace_var_fabric_capacities" {
  value = var.fabric_capacities
}
