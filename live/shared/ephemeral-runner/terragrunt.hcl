include "root" {
  path = find_in_parent_folders("root.hcl")
}

locals {
  env = read_terragrunt_config(find_in_parent_folders("env.hcl"))
}

terraform {
  source = "../../../modules/github-ephemeral-runner"
}

dependency "network" {
  config_path = "../network"
}

inputs = {
  resource_group_name = "rg-ilicic-devops-shared"
  location            = local.env.locals.location

  key_vault_id = "/subscriptions/d960facb-8e1a-44d3-be23-1c460b7077ee/resourceGroups/rg-ilicic-devops-shared/providers/Microsoft.KeyVault/vaults/kv-ilicic-devops-shared"

  subnet_id = dependency.network.outputs.subnet_ids["ephemeral_runner"]

  acr_id = "/subscriptions/d960facb-8e1a-44d3-be23-1c460b7077ee/resourceGroups/rg-ilicic-devops-shared/providers/Microsoft.ContainerRegistry/registries/acrilicicdevops"

  acr_login_server = "acrilicicdevops.azurecr.io"

  runner_image = "acrilicicdevops.azurecr.io/github-runner@sha256:9dca9555f7825328228f0331de681f63f8c379388792dc3e1fd8d6e81bbc3b4c"

  github_app_id          = "6029287"
  github_installation_id = "188343231"

  github_owner      = "zrre"
  github_repository = "devops-ilicic-ci"

  runner_label = "ilicic-ephemeral"

  github_app_secret_uri = "https://kv-ilicic-devops-shared.vault.azure.net/secrets/github-app-private-key"

  environment_name             = "cae-ilicic-runners-shared"
  log_analytics_workspace_name = "law-ilicic-runners-shared"
  identity_name                = "id-ilicic-github-runner"

  tags = local.env.locals.tags
}
