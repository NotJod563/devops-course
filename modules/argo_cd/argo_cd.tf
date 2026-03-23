resource "helm_release" "argocd" {
  name             = "argocd"
  namespace        = "argocd"
  repository       = "https://argoproj.github.io/argo-helm"
  chart            = "argo-cd"
  version          = "7.8.13"
  create_namespace = true

  values = [
    file("${path.module}/values.yaml")
  ]
}

resource "helm_release" "argocd_apps" {
  name       = "argocd-apps"
  namespace  = "argocd"
  chart      = "${path.module}/charts"

  depends_on = [helm_release.argocd]

  set {
    name  = "gitRepoUrl"
    value = var.git_repo_url
  }

  set {
    name  = "gitTargetRevision"
    value = var.git_target_revision
  }

  set {
    name  = "appNamespace"
    value = var.app_namespace
 
 }
}
