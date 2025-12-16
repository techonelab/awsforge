variable "name" {
  description = "Project name"
  type        = string
}

variable "cidr" {
  description = "Main CIDR block for the VPC"
  type        = string
}

variable "azs" {
  description = "A list of AZs"
  type        = list(string)
}

variable "public_subnets" {
  description = "A list of public sub"
  type        = list(string)
}

variable "private_subnets" {
  description = "A list of public sub"
  type        = list(string)
}

variable "enable_nat_gateway" {
  description = "Should be true to create NAT gateways to give internet access to private subnets"
  type        = bool
  default     = true
}

variable "single_nat_gateway" {
  description = "Should be true if you want to provision a single NAT Gateway in the first AZ"
  type        = bool
  default     = false # We require HA, so this is false.
}

variable "enable_dns_hostnames" {
  description = "Should be true to enable DNS hostnames in the VPC"
  type        = bool
  default     = true
}

variable "enable_dns_support" {
  description = "Should be true to enable DNS support in the VPC"
  type        = bool
  default     = true
}

variable "tags" {
  description = "A map of tags to apply to all resources"
  type        = map(string)
  default     = {}
}

variable "private_sub_env" {
  type    = list(string)
  default = ["dev", "qa", "stg"]
}