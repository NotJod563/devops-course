variable "cluster_name" {
  description = "Назва EKS кластера"
  type        = string
}

variable "git_repo_url" {
  description = "URL Git репозиторію з Helm chart"
  type        = string
  default     = "https://github.com/NotJod563/infra.git"
}

variable "git_target_revision" {
  description = "Гілка Git репозиторію"
  type        = string
  default     = "main"
}

variable "app_namespace" {
  description = "Namespace для Django застосунку"
  type        = string
  default     = "django-app"
}
