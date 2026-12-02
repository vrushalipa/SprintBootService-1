terraform {
  backend "s3" {
    bucket         = "terraform-prod-state"
    key            = "prod/terraform.tfstate"
    region         = "us-east-2"
    dynamodb_table = "terraform-locks"
  }
}
