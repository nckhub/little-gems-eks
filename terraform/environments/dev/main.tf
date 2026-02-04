module "network" {
  source          = "../../modules/network"
  project_name    = var.project_name
  vpc_cidr        = var.vpc_cidr
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets
  azs             = var.azs
}

module "eks" {
  source             = "../../modules/eks"
  cluster_name       = "little-gems-dev"
  vpc_id             = module.network.vpc_id
  subnet_ids         = module.network.private_subnet_ids
  node_instance_type = var.node_instance_type
}

module "iam" {
  source              = "../../modules/iam"
  cluster_name        = module.eks.cluster_name
  oidc_provider_arn  = module.eks.oidc_provider_arn
  oidc_provider_url  = module.eks.oidc_provider_url
}
