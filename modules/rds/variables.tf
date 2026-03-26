variable "name" {
  description = "Назва інстансу або кластера"
  type        = string
}

variable "engine" {
  description = "Тип БД для RDS"
  type        = string
  default     = "postgres"
}

variable "engine_cluster" {
  description = "Тип БД для Aurora"
  type        = string
  default     = "aurora-postgresql"
}

variable "engine_version" {
  description = "Версія БД для RDS"
  type        = string
  default     = "17.2"
}

variable "engine_version_cluster" {
  description = "Версія БД для Aurora"
  type        = string
  default     = "15.3"
}

variable "instance_class" {
  description = "Клас інстансу"
  type        = string
  default     = "db.t3.medium"
}

variable "allocated_storage" {
  description = "Обсяг сховища в ГБ"
  type        = number
  default     = 20
}

variable "db_name" {
  description = "Ім'я бази даних"
  type        = string
}

variable "username" {
  description = "Логін адміністратора"
  type        = string
}

variable "password" {
  description = "Пароль адміністратора"
  type        = string
  sensitive   = true
}

variable "vpc_id" {
  description = "ID VPC"
  type        = string
}

variable "subnet_private_ids" {
  description = "Список приватних сабнетів"
  type        = list(string)
}

variable "subnet_public_ids" {
  description = "Список публічних сабнетів"
  type        = list(string)
}

variable "publicly_accessible" {
  description = "Чи доступна БД з інтернету"
  type        = bool
  default     = false
}

variable "multi_az" {
  description = "Multi-AZ для відмовостійкості"
  type        = bool
  default     = false
}

variable "use_aurora" {
  description = "true = Aurora, false = RDS"
  type        = bool
  default     = false
}

variable "aurora_instance_count" {
  description = "Кількість інстансів Aurora"
  type        = number
  default     = 2
}

variable "aurora_replica_count" {
  description = "Кількість read-реплік Aurora"
  type        = number
  default     = 1
}

variable "backup_retention_period" {
  description = "Днів зберігання бекапів"
  type        = number
  default     = 7
}

variable "parameters" {
  description = "Параметри БД"
  type        = map(string)
  default     = {}
}

variable "parameter_group_family_rds" {
  description = "Родина параметрів для RDS"
  type        = string
  default     = "postgres17"
}

variable "parameter_group_family_aurora" {
  description = "Родина параметрів для Aurora"
  type        = string
  default     = "aurora-postgresql15"
}

variable "tags" {
  description = "Теги для ресурсів"
  type        = map(string)
  default     = {}
}
