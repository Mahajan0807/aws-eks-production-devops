resource "aws_s3_bucket" "terraform_state" {
  bucket        = "aws-eks-production-devops-tfstate-310139746442"
  force_destroy = false

  tags = {
    Project     = "aws-eks-production-devops"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}