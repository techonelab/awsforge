include "root" {
  path = find_in_parent_folders(2, "../../common/root.hcl") 
}

locals {
  region_name = path_relative_to_include(find_in_parent_folders(0)) 
  environment = path_relative_to_include(find_in_parent_folders(1))
  all_private_subnet_ids = dependency.vpc.outputs.private_subnets_ids 
  dev_private_cidrs = include.root.locals.network_config.private_dev_cidrs
  subnet_map = dependency.vpc.outputs.private_subnets_map

  dev_subnet_ids = [
    for cidr in local.dev_private_cidrs:
    lookup(local.subnet_map, cidr, null)
  ]
  public_subnet_ids = dependency.vpc.outputs.public_subnets_ids

}

dependency "vpc" {
  config_path = "../../common/vpc/${local.region_name}" 
}

terraform {
  source = "../../../../module/eks" 
}

inputs = {
  cluster_name    = "${include.root.locals.project_name}-${local.environment}-${local.region_name}"
  #you can change this version if necessary per environment ensuring only the stable version is used in root or parent configuration
  eks_cluster_version = include.root.locals.eks_cluster_version
  eks_module_version = include.root.locals.eks_module_version
  vpc_id          = dependency.vpc.outputs.vpc_id
  
  subnet_ids      = local.dev_subnet_ids 
  
  control_plane_security_group_ingress_rules = {
    all_public = {
      description = "Public access to control plane for LBC/external components"
      type        = "ingress"
      from_port   = 443
      to_port     = 443
      protocol    = "tcp"
      cidr_blocks = [for id in local.public_subnet_ids : id] 
    }
  }

  vpc_cni_enable_prefix_delegation = true
  
  eks_managed_node_groups = {
    critical_infra = {
      name             = "${local.environment}-critical-infra"
      instance_types   = ["m5.large"] 
      min_size         = 2
      max_size         = 3
      desired_size     = 2
      taints = [{ key = "purpose", value = "infra", effect = "NO_SCHEDULE" }]
      vpc_security_group_ids = [
        dependency.eks.outputs.worker_node_security_group_id 
      ]
    }
  }

  enable_irsa                     = true 
  enable_karpenter                = true
  karpenter_subnet_ids            = local.dev_subnet_ids 
  
  tags = merge(include.root.locals.common_tags, {
    Environment = local.environment
  })
}