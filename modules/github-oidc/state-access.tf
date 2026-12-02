resource "azurerm_role_assignment" "state_reader" {
  count = var.state_read_access == null ? 0 : 1

  scope                = var.state_read_access.container_scope
  role_definition_name = "Storage Blob Data Reader"

  principal_id   = azuread_service_principal.github.object_id
  principal_type = "ServicePrincipal"

  skip_service_principal_aad_check = true

  condition_version = "2.0"

  condition = <<-EOT
    (
      (
        !(ActionMatches{'Microsoft.Storage/storageAccounts/blobServices/containers/blobs/read'}
        AND NOT SubOperationMatches{'Blob.List'})
      )
      OR
      (
        ${join(" OR\n        ", [
  for path in sort(tolist(var.state_read_access.blob_paths)) :
  "@Resource[Microsoft.Storage/storageAccounts/blobServices/containers/blobs:path] StringEquals '${path}'"
])}
      )
    )
  EOT
}
