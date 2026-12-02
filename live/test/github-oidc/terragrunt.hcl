include "root" {
  path = find_in_parent_folders("root.hcl")
}

locals {
  subscription_id = get_env("ARM_SUBSCRIPTION_ID")
  tenant_id       = get_env("ILICIC_TENANT_ID")
}

terraform {
  source = "../../../modules/github-oidc"
}

inputs = {
  tenant_id       = local.tenant_id
  subscription_id = local.subscription_id

  state_read_access = {
    container_scope = "/subscriptions/${local.subscription_id}/resourceGroups/rg-ilicic-devops-tfstate/providers/Microsoft.Storage/storageAccounts/stilicicdevopstf/blobServices/default/containers/tfstate-test"

    blob_paths = [
      "test/resource-group.tfstate",
      "test/network.tfstate",
      "test/bastion.tfstate",
    ]
  }

  application_name = "sp-ilicic-github-test-plan"

  github_repository = "zrre/devops-ilicic-ci"

  github_environment = "test-plan"

  github_subject = "repo:zrre@108275699/devops-ilicic-ci@1481060593:ref:refs/heads/main"

  owner_object_ids = [
    "5c27445f-9051-4cbb-864e-b8024dfd232c"
  ]

  reader_scopes = [
    "/subscriptions/${local.subscription_id}/resourceGroups/rg-ilicic-devops-test"
  ]
}
