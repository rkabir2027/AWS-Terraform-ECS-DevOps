provider "aws" {
  region = "eu-west-2"

  default_tags {
    tags = {
      Project     = "AWS-Terraform-ECS-DevOps"
      Environment = "dev"
      ManagedBy   = "Terraform"
    }
  }
}