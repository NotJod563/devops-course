# Homework 7 — Kubernetes + Helm

## Опис

Розгортання Django-застосунку в AWS EKS кластері за допомогою Terraform та Helm.

## Структура проєкту
```
lesson-7/
├── main.tf                  # Головний файл для підключення модулів
├── backend.tf               # Налаштування бекенду для стейтів (S3 + DynamoDB)
├── outputs.tf               # Загальні виводи ресурсів
├── modules/
│   ├── s3-backend/          # Модуль для S3 та DynamoDB
│   ├── vpc/                 # Модуль для VPC
│   ├── ecr/                 # Модуль для ECR
│   └── eks/                 # Модуль для Kubernetes кластера
└── charts/
    └── django-app/          # Helm-чарт для Django
        ├── templates/
        │   ├── deployment.yaml
        │   ├── service.yaml
        │   ├── configmap.yaml
        │   └── hpa.yaml
        ├── Chart.yaml
        └── values.yaml
```

## Попередні вимоги

- Terraform >= 1.0
- AWS CLI v2
- kubectl
- Helm 3
- Docker
- AWS акаунт з налаштованими credentials

> **Примітка:** У `values.yaml` замініть `123456789012` на ваш реальний AWS Account ID.

## Розгортання

### 1. Terraform — створення інфраструктури
```bash
cd lesson-7
terraform init
terraform plan
terraform apply
```

### 2. Підключення до EKS кластера
```bash
aws eks update-kubeconfig --name django-eks-cluster --region us-west-2
kubectl get nodes
```

### 3. Завантаження Docker-образу в ECR
```bash
# Логін до ECR
aws ecr get-login-password --region us-west-2 | docker login --username AWS --password-stdin <ACCOUNT_ID>.dkr.ecr.us-west-2.amazonaws.com

# Тегування та пуш образу
docker tag django-app:latest <ACCOUNT_ID>.dkr.ecr.us-west-2.amazonaws.com/django-app:latest
docker push <ACCOUNT_ID>.dkr.ecr.us-west-2.amazonaws.com/django-app:latest
```

### 4. Розгортання через Helm
```bash
helm install django-app ./charts/django-app
```

### 5. Перевірка
```bash
kubectl get pods
kubectl get svc
kubectl get hpa
kubectl get configmap
```

## Компоненти

| Компонент | Опис |
|-----------|------|
| **EKS** | Kubernetes кластер у існуючій VPC |
| **ECR** | Реєстр Docker-образів для Django |
| **Deployment** | Розгортання Django з образом з ECR |
| **Service** | LoadBalancer для зовнішнього доступу |
| **HPA** | Автоскейлінг від 2 до 6 подів при CPU > 70% |
| **ConfigMap** | Змінні середовища для Django |


# Terraform RDS Module

Універсальний модуль для створення керованої БД в AWS.
Підтримує звичайну RDS та Aurora Cluster.

## Використання

```hcl
module "rds" {
  source             = "./modules/rds"
  name               = "myapp-db"
  use_aurora         = false
  engine             = "postgres"
  engine_version     = "17.2"
  instance_class     = "db.t3.medium"
  allocated_storage  = 20
  db_name            = "myapp"
  username           = "postgres"
  password           = "yourpassword"
  vpc_id             = module.vpc.vpc_id
  subnet_private_ids = module.vpc.private_subnets
  subnet_public_ids  = module.vpc.public_subnets
  multi_az           = true

  parameters = {
    max_connections = "200"
  }
}
```

## Як змінити тип БД

- **Звичайна RDS:** `use_aurora = false`, `engine = "postgres"`
- **Aurora:** `use_aurora = true`, `engine_cluster = "aurora-postgresql"`

## Змінні

| Змінна | Тип | Опис | Default |
|---|---|---|---|
| `name` | `string` | Назва інстансу | — |
| `use_aurora` | `bool` | Aurora чи RDS | `false` |
| `engine` | `string` | Engine для RDS | `postgres` |
| `engine_cluster` | `string` | Engine для Aurora | `aurora-postgresql` |
| `instance_class` | `string` | Клас інстансу | `db.t3.medium` |
| `allocated_storage` | `number` | Обсяг в ГБ | `20` |
| `multi_az` | `bool` | Мульти-AZ | `false` |
| `parameters` | `map(string)` | Параметри БД | `{}` |
| `parameter_group_family_rds` | `string` | Родина для RDS | `postgres17` |
| `parameter_group_family_aurora` | `string` | Родина для Aurora | `aurora-postgresql15` |

## Як змінити клас інстансу

Змініть значення `instance_class`, наприклад:

- `db.t3.micro` — dev
- `db.t3.medium` — staging
- `db.r6g.large` — production
