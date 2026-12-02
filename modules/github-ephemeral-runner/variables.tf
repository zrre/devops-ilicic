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

variable "acr_id" {
  type = string
}

variable "acr_login_server" {
  type = string
}

variable "runner_image" {
  type = string
}

variable "github_app_id" {
  type = string
}

variable "github_installation_id" {
  type = string
}

variable "github_owner" {
  type = string
}

variable "github_repository" {
  type = string
}

variable "runner_label" {
  type    = string
  default = "ilicic-ephemeral"
}

variable "github_app_secret_uri" {
  type = string
}
