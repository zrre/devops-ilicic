resource "azurerm_role_assignment" "acr_pull" {
  scope                = var.acr_id
  role_definition_name = "AcrPull"

  principal_id   = azurerm_user_assigned_identity.runner.principal_id
  principal_type = "ServicePrincipal"

  skip_service_principal_aad_check = true
}
