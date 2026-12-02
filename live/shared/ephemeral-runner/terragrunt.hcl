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

  subnet_id = dependency.network.outputs.subnet_ids["ephemeral_runner"]

  environment_name             = "cae-ilicic-runners-shared"
  log_analytics_workspace_name = "law-ilicic-runners-shared"
  identity_name                = "id-ilicic-github-runner"

  tags = local.env.locals.tags
}
