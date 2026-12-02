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
