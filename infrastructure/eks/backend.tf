terraform {
  backend "s3" {
    bucket       = "aws-eks-production-devops-tfstate-310139746442"
    key          = "eks/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
