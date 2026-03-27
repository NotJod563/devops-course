variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "eu-central-1"
}

variable "project_name" {
  description = "Project name prefix"
  type        = string
  default     = "devops-final"
}

variable "state_bucket_name" {
  description = "S3 bucket for Terraform state"
  type        = string
  default     = "devops-final-tfstate"
}

variable "state_lock_table" {
  description = "DynamoDB table for state locking"
  type        = string
  default     = "devops-final-lock"
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "Availability zones"
  type        = list(string)
  default     = ["eu-central-1a", "eu-central-1b"]
}

variable "db_password" {
  description = "Database password"
  type        = string
  sensitive   = true
  default     = "SuperSecret123!"
}
