terraform {
  required_version = ">= 1.17.0"
  backend "s3" {
    bucket         = "terraform-prod-state"
    key            = "prod/terraform.tfstate"
    region         = "us-east-2"
    dynamodb_table = "terraform-locks"
  }
}
