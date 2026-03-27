output "prometheus_release_name" {
  description = "Helm release name for Prometheus stack"
  value       = helm_release.prometheus.name
}

output "monitoring_namespace" {
  description = "Namespace where monitoring is deployed"
  value       = kubernetes_namespace.monitoring.metadata[0].name
}
