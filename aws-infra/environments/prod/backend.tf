terraform {
 
  backend "s3" {
 
    bucket = "terraform-state-prod"
 
    key = "prod/terraform.tfstate"
 
    region = "us-east-2"
 
    dynamodb_table = "terraform-lock"
 
    encrypt = true
  }
}

