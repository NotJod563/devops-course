terraform {
  backend "s3" {
    bucket         = "devops-final-tfstate"
    key            = "final-project/terraform.tfstate"
    region         = "eu-central-1"
    dynamodb_table = "devops-final-lock"
    encrypt        = true
  }
}
