terraform {
  backend "s3" {
    bucket         = "chabanov-tf-state-lesson5"
    key            = "lesson-5/terraform.tfstate"
    region         = "us-west-2"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}
