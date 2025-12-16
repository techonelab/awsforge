variable "name" {
  description = "Name used for the EKS Cluster and tagging"
  type        = string
}

variable "vpc_id" {
  description = "VPC id"
  type        = string
}

variable "subnet_ids" {
  description = "Private subnet IDs dedicated for the EKS worker nodes"
  type        = list(string)
}

variable "public_subnet_ids" {
  description = "Public subnet IDs for the Load Balancer Controller"
  type        = list(string)
}

variable "eks_cluster_version" {
  description = "Kubernetes version"
  type        = string
}

variable "eks_module_version" {
  description = "eks module version"
  type        = string
}

variable "cluster_endpoint_private_access" {
  description = "Enable private access to the cluster endpoint"
  type        = bool
  default     = true
}

variable "cluster_endpoint_public_access" {
  description = "Enable public access to the cluster endpoint"
  type        = bool
  default     = false
}

variable "vpc_cni_enable_prefix_delegation" {
  description = "Enable CNI prefix"
  type        = bool
  default     = true
}

variable "worker_node_security_group_id" {
  description = "Worker node SG"
  type        = string
}

variable "eks_managed_node_groups" {
  description = "EKS managed node"
  type        = any
  default     = {}
}

variable "enable_karpenter" {
  description = "Switch if to enable karpenter component"
  type        = bool
  default     = false
}

variable "karpenter_subnet_ids" {
  description = "List of private subnet IDs where Karpenter will launch nodes"
  type        = list(string)
}

variable "tags" {
  description = "A map of tags to apply to all resources"
  type        = map(string)
  default     = {}
}

variable "cluster_security_group_id" { 
  type = string 
}