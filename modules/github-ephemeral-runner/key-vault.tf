resource "azurerm_role_assignment" "github_app_secret_reader" {
  scope = "${var.key_vault_id}/secrets/${var.github_app_secret_name}"

  role_definition_name = "Key Vault Secrets User"

  principal_id   = azurerm_user_assigned_identity.runner.principal_id
  principal_type = "ServicePrincipal"

  skip_service_principal_aad_check = true
}
