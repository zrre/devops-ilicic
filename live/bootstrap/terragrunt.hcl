terraform_binary = "tofu"
terraform {
  source = "../../modules/bootstrap"
}

generate "backend" {
  path      = "backend.tf"
  if_exists = "overwrite_terragrunt"

  contents = <<EOF
terraform {
  backend "azurerm" {
    resource_group_name  = "rg-ilicic-devops-tfstate"
    storage_account_name = "stilicicdevopstf"
    container_name       = "tfstate-bootstrap"
    key                  = "bootstrap/terraform.tfstate"
    use_azuread_auth     = true
  }
}
EOF
}

inputs = {
  resource_group_name  = "rg-ilicic-devops-tfstate"
  location             = "westeurope"
  storage_account_name = "stilicicdevopstf"

  additional_state_containers = [
    "tfstate-test",
    "tfstate-prod",
    "tfstate-shared",
    "tfstate-bootstrap",
  ]

  allowed_public_ips = [
    "77.46.241.175",
    "79.175.106.38",
    "178.221.121.217",
    "93.86.182.168",
    "109.93.112.233",
    "20.229.81.156",
    "178.221.101.15",
  ]

  allowed_virtual_network_subnet_ids = [
    "/subscriptions/d960facb-8e1a-44d3-be23-1c460b7077ee/resourceGroups/rg-ilicic-devops-shared/providers/Microsoft.Network/virtualNetworks/vnet-ilicic-devops-shared/subnets/snet-runner-shared",
    "/subscriptions/d960facb-8e1a-44d3-be23-1c460b7077ee/resourceGroups/rg-ilicic-devops-test/providers/Microsoft.Network/virtualNetworks/vnet-ilicic-devops-test/subnets/snet-mgmt-test",
    "/subscriptions/d960facb-8e1a-44d3-be23-1c460b7077ee/resourceGroups/rg-ilicic-devops-shared/providers/Microsoft.Network/virtualNetworks/vnet-ilicic-devops-shared/subnets/snet-ephemeral-runner-shared",
  ]

  blob_data_contributor_principal_ids = [
    "5c27445f-9051-4cbb-864e-b8024dfd232c",
  ]

  tags = {
    owner       = "znebrigic"
    environment = "shared"
    managed_by  = "terragrunt"
    project     = "ilicic-devops"
  }

}
