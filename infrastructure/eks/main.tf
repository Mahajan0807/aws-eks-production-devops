
module "vpc" {
  source = "./modules/vpc"

  project_name = var.cluster_name
  environment  = var.environment
}

module "iam" {
  source = "./modules/iam"

  cluster_name = var.cluster_name
}

module "eks" {
  source = "./modules/eks"

  cluster_name       = var.cluster_name
  kubernetes_version = var.kubernetes_version
  node_instance_type = var.node_instance_type

  cluster_role_arn = module.iam.cluster_role_arn
  node_role_arn    = module.iam.node_role_arn

  subnet_ids = module.vpc.public_subnet_ids

  depends_on = [module.iam]
}
