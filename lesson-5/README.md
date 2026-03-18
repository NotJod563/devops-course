# Lesson 5: Infrastructure as Code (Terraform)

## Опис проєкту
Terraform-проєкт для створення інфраструктури на AWS з модульним підходом.

## Структура проєкту
- s3-backend - S3-бакет для збереження стейтів + DynamoDB для блокування
- vpc - VPC з 3 публічними та 3 приватними підмережами, IGW, NAT GW, маршрутизація
- ecr - ECR репозиторій для зберігання Docker-образів

## Команди
terraform init - ініціалізація
terraform plan - перевірка плану
terraform apply - створення ресурсів
terraform destroy - видалення ресурсів

## Порядок першого запуску
1. Переконатися що backend.tf закоментований
2. terraform init
3. terraform apply (ввести yes)
4. Розкоментувати вміст backend.tf
5. terraform init -reconfigure (ввести yes)

## Порядок відновлення після terraform destroy
1. Закоментувати backend.tf
2. terraform init та terraform apply
3. Розкоментувати backend.tf
4. terraform init -reconfigure

## Модулі

### s3-backend
Створює S3-бакет з версіонуванням для Terraform state та DynamoDB таблицю для блокування стейтів.

### vpc
Створює VPC (10.0.0.0/16), 3 публічні та 3 приватні підмережі, Internet Gateway, NAT Gateway та маршрутизацію.

### ecr
Створює ECR репозиторій для Docker-образів з автоматичним скануванням та політикою доступу.
