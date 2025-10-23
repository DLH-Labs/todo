terraform {
  backend "s3" {
    bucket         = "dlhcorp-devsecops-pac-terraform-state"
    key            = "checklist/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-lock"
  }
}