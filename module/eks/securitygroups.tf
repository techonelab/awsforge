
resource "aws_security_group" "worker_node" {
  name        = "${var.name}-worker-node-sg"
  description = "Security group for EKS worker nodes (MNG and Karpenter)"
  vpc_id      = var.vpc_id

  tags = merge(var.tags, {
    Name = "${var.name}-worker-node-sg"
    "karpenter.sh/discovery" = var.name 
  })
  depends_on = [module.eks]
}

resource "aws_security_group_rule" "worker_node_ingress_self" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  source_security_group_id = aws_security_group.worker_node.id
  security_group_id        = aws_security_group.worker_node.id
  description              = "Allow all traffic within the worker nodes"
}

resource "aws_security_group_rule" "worker_node_ingress_control_plane" {
  type                     = "ingress"
  from_port                = 10250
  to_port                  = 65535
  protocol                 = "tcp"
  source_security_group_id = module.eks.cluster_primary_security_group_id
  security_group_id        = aws_security_group.worker_node.id
  description              = "Allow EKS Control Plane to Worker Nodes"
}

resource "aws_security_group_rule" "worker_node_egress_all" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.worker_node.id
  description       = "Allow all outbound traffic to NATs"
}
