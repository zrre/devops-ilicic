include "root" {
  path = find_in_parent_folders("root.hcl")
}

dependency "aks" {
  config_path = "../aks"

  mock_outputs_allowed_terraform_commands = [
    "init",
    "validate",
    "plan",
  ]

  mock_outputs = {
    cluster_name = "aks-ilicic-devops-test"
  }
}

dependencies {
  paths = [
    "../argocd"
  ]
}

terraform {
  source = "../../../modules/argocd-bootstrap"
}

inputs = {
  kubeconfig_path = get_env(
    "KUBECONFIG",
    "~/.kube/config"
  )

  kube_context = get_env(
    "KUBE_CONTEXT",
    "${dependency.aks.outputs.cluster_name}-admin"
  )

  appproject_manifest = file(
    "${get_repo_root()}/kubernetes/argocd/appproject.yaml"
  )

  additional_manifests = [
    file(
      "${get_repo_root()}/kubernetes/argocd/bootstrap-project.yaml"
    ),
    file(
      "${get_repo_root()}/kubernetes/argocd/environments-applicationset.yaml"
    )
  ]

  applicationset_manifest = file(
    "${get_repo_root()}/kubernetes/argocd/applicationset.yaml"
  )
}