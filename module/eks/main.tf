module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = var.eks_module_version

  cluster_name    = var.name
  cluster_version = var.eks_cluster_version 

  vpc_id                   = var.vpc_id
  subnet_ids               = var.subnet_ids 
  control_plane_subnet_ids = var.subnet_ids 

  cluster_endpoint_private_access = var.cluster_endpoint_private_access
  cluster_endpoint_public_access  = var.cluster_endpoint_public_access
  
  eks_managed_node_groups = var.eks_managed_node_groups

  tags = var.tags
}

resource "aws_security_group_rule" "allow_cluster_to_worker_ports" {
  type                     = "egress"
  from_port                = 443
  to_port                  = 65535 
  protocol                 = "tcp"
  security_group_id        = module.eks.cluster_primary_security_group_id
  source_security_group_id = aws_security_group.worker_node.id 
  description              = "Allow EKS Control Plane Egress to Worker Nodes"
  depends_on               = [aws_security_group.worker_node]
}