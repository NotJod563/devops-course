output "rds_endpoint" {
  description = "Endpoint звичайної RDS"
  value       = var.use_aurora ? null : aws_db_instance.standard[0].endpoint
}

output "rds_arn" {
  description = "ARN звичайної RDS"
  value       = var.use_aurora ? null : aws_db_instance.standard[0].arn
}

output "aurora_cluster_endpoint" {
  description = "Writer endpoint Aurora"
  value       = var.use_aurora ? aws_rds_cluster.aurora[0].endpoint : null
}

output "aurora_reader_endpoint" {
  description = "Reader endpoint Aurora"
  value       = var.use_aurora ? aws_rds_cluster.aurora[0].reader_endpoint : null
}

output "security_group_id" {
  description = "ID Security Group для БД"
  value       = aws_security_group.rds.id
}
