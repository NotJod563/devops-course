output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "eks_cluster_name" {
  description = "EKS Cluster name"
  value       = module.eks.cluster_name
}

output "eks_cluster_endpoint" {
  description = "EKS Cluster endpoint"
  value       = module.eks.cluster_endpoint
}

output "ecr_repository_url" {
  description = "ECR Repository URL"
  value       = module.ecr.repository_url
}

output "rds_endpoint" {
  description = "RDS endpoint"
  value       = module.rds.db_endpoint
}

output "jenkins_namespace" {
  description = "Jenkins namespace"
  value       = "jenkins"
}

output "argocd_namespace" {
  description = "Argo CD namespace"
  value       = "argocd"
}

output "monitoring_namespace" {
  description = "Monitoring namespace"
  value       = "monitoring"
}
