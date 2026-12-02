output "environment_id" {
  value = azurerm_container_app_environment.runner.id
}

output "environment_name" {
  value = azurerm_container_app_environment.runner.name
}

output "identity_id" {
  value = azurerm_user_assigned_identity.runner.id
}

output "identity_client_id" {
  value = azurerm_user_assigned_identity.runner.client_id
}

output "identity_principal_id" {
  value = azurerm_user_assigned_identity.runner.principal_id
}

output "log_analytics_workspace_id" {
  value = azurerm_log_analytics_workspace.runner.id
}

output "job_id" {
  value = azurerm_container_app_job.runner.id
}

output "job_name" {
  value = azurerm_container_app_job.runner.name
}
