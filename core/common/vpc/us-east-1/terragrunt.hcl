include "root" {
  path = find_in_parent_folders(2, "../../root.hcl") 
}

locals {
  region_name = path_relative_to_include(find_in_parent_folders(0))
  all_private_cidrs = setunion(
    include.root.locals.network_config.private_dev_cidrs
    #include.root.locals.network_config.private_stg_cidrs
  )
}

terraform {
  source = "../../../../module/vpc" 
}

inputs = {
  name                 = "${include.root.locals.project_name}"
  cidr                 = include.root.locals.network_config.vpc_cidr
  # adjust accordingly, NOTE: make adjustment to root.hcl values for cidrs as well
  # both for public and private
  azs                  = ["${local.region_name}a", "${local.region_name}b", "${local.region_name}c"]
  public_subnets       = include.root.locals.network_config.public_cidrs
  private_subnets      = "${local.all_private_cidrs}"
  enable_nat_gateway   = true
  single_nat_gateway   = false 
  enable_dns_hostnames = true
  enable_dns_support   = true
  
  tags = merge(include.root.locals.common_tags, {
  })
}