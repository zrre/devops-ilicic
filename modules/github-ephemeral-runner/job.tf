resource "azurerm_container_app_job" "runner" {
  name                         = "caj-ilicic-github-runner"
  location                     = var.location
  resource_group_name          = var.resource_group_name
  container_app_environment_id = azurerm_container_app_environment.runner.id

  workload_profile_name = "Consumption"

  replica_timeout_in_seconds = 1800
  replica_retry_limit        = 0

  identity {
    type = "UserAssigned"

    identity_ids = [
      azurerm_user_assigned_identity.runner.id
    ]
  }

  registry {
    server   = var.acr_login_server
    identity = azurerm_user_assigned_identity.runner.id
  }

  secret {
    name                = "github-app-private-key"
    identity            = azurerm_user_assigned_identity.runner.id
    key_vault_secret_id = var.github_app_secret_uri
  }

  event_trigger_config {
    parallelism              = 1
    replica_completion_count = 1

    scale {
      min_executions              = 0
      max_executions              = 2
      polling_interval_in_seconds = 30

      rules {
        name             = "github-runner"
        custom_rule_type = "github-runner"

        metadata = {
          owner                     = var.github_owner
          runnerScope               = "repo"
          repos                     = var.github_repository
          labels                    = var.runner_label
          targetWorkflowQueueLength = "1"
          applicationID             = var.github_app_id
          installationID            = var.github_installation_id
        }

        authentication {
          secret_name       = "github-app-private-key"
          trigger_parameter = "appKey"
        }
      }
    }
  }

  template {
    container {
      name   = "github-runner"
      image  = var.runner_image
      cpu    = 2
      memory = "4Gi"

      env {
        name  = "GITHUB_APP_ID"
        value = var.github_app_id
      }

      env {
        name  = "GITHUB_INSTALLATION_ID"
        value = var.github_installation_id
      }

      env {
        name        = "GITHUB_APP_PRIVATE_KEY"
        secret_name = "github-app-private-key"
      }

      env {
        name  = "GITHUB_OWNER"
        value = var.github_owner
      }

      env {
        name  = "GITHUB_REPO"
        value = var.github_repository
      }

      env {
        name  = "RUNNER_LABEL"
        value = var.runner_label
      }
    }
  }

  depends_on = [
    azurerm_role_assignment.acr_pull,
    azurerm_role_assignment.github_app_secret_reader
  ]

  tags = var.tags
}
