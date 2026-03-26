output "s3_bucket_name" {
  description = "Назва S3-бакета для стейтів"
  value       = module.s3_backend.s3_bucket_name
}

output "dynamodb_table_name" {
  description = "Назва таблиці DynamoDB"
  value       = module.s3_backend.dynamodb_table_name
}

output "vpc_id" {
  description = "ID VPC"
  value       = module.vpc.vpc_id
}

output "public_subnets" {
  description = "ID публічних підмереж"
  value       = module.vpc.public_subnets
}

output "private_subnets" {
  description = "ID приватних підмереж"
  value       = module.vpc.private_subnets
}

output "ecr_repository_url" {
  description = "URL ECR репозиторію"
  value       = module.ecr.repository_url
}

output "eks_cluster_name" {
  description = "Назва EKS кластера"
  value       = module.eks.cluster_name
}

output "eks_cluster_endpoint" {
  description = "Endpoint EKS кластера"
  value       = module.eks.cluster_endpoint
}


# --- Jenkins Outputs ---

output "jenkins_release_name" {
  value = module.jenkins.jenkins_release_name
}

output "jenkins_namespace" {
  value = module.jenkins.jenkins_namespace
}

# --- Argo CD Outputs ---

output "argocd_release_name" {
  value = module.argo_cd.argocd_release_name
}

output "argocd_namespace" {
  value = module.argo_cd.argocd_namespace
}

# --- EKS Additional Outputs ---

output "oidc_provider_arn" {
  value = module.eks.oidc_provider_arn
}

output "db_endpoint" {
  value = module.rds.rds_endpoint
}

output "aurora_endpoint" {
  value = module.rds.aurora_cluster_endpoint
}
