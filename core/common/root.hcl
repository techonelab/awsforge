locals {
  #  project_name = "<change this to your project name>"
  project_name = "orchestra"

  eks_cluster_version = "1.29"
  eks_module_version = "20.12.0"

  common_tags = {
    Project     = local.project_name
    Owner       = "tech1master"
    ManagedBy   = "Terragrunt"
  }

  env_map = {
    "prd" = null
    "stg" = "staging"
    "qa"  = "qa"
    "dev" = "dev"
  }

  current_path = get_terragrunt_dir()
  trim = trim(local.current_path, "/")
  part_trim = split("/", local.trim)
  region_name = element(local.part_trim, -1)

  network_config = {
    vpc_cidr          = "10.0.0.0/22" 
    #adjust accordingly how many subnet needed base on how many AZ you will use
    public_cidrs = [
      "10.0.0.0/24",
      "10.0.1.0/24",
      "10.0.2.0/24" 
    ]
    
    private_dev_cidrs = [
      "10.0.3.0/24",
      "10.0.4.0/24",
      "10.0.5.0/24"
    ]
    #private_stg_cidrs = [
    #  "10.0.6.0/24",
    #  "10.0.7.0/24",
    #  "10.0.8.0/24"
    #]
  }
}

remote_state {
  backend = "s3"
  config = {

    region_name    = "${local.region_name}"
    bucket         = "${local.project_name}-tfstate-bucket"
    key            = "${path_relative_to_include()}/terraform.tfstate"
    encrypt        = true
    use_lockfile   = true
  }
}

generate "provider" {
  path      = "provider.tf"
  if_exists = "overwrite_terragrunt"
  contents  = <<EOF
provider "aws" {
  region = "${local.region_name}"
}

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  required_version = ">= 1.0"
}
EOF
}