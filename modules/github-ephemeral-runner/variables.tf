variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "environment_name" {
  type = string
}

variable "log_analytics_workspace_name" {
  type = string
}

variable "identity_name" {
  type = string
}

variable "tags" {
  type = map(string)
}

variable "key_vault_id" {
  type = string
}

variable "github_app_secret_name" {
  type    = string
  default = "github-app-private-key"
}
