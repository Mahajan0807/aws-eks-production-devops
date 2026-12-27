provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "aws-eks-production-devops"
      Environment = var.environment
      ManagedBy   = "Terraform"
    }
  }
}
