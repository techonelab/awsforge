output "vpc_id" {
  description = "The ID of the created VPC"
  value       = aws_vpc.vpc.id
}

output "public_subnets_ids" {
  description = "List of IDs of public subnets"
  value       = aws_subnet.public[*].id
}

output "private_subnets_ids" {
  description = "List of IDs of private subnets"
  value       = aws_subnet.private[*].id
}

output "private_subnets_map" {
  description = "A map of private subnet CIDR to Subnet ID"
  value = {
    for cidr, id in zipmap(aws_subnet.private[*].cidr_block, aws_subnet.private[*].id) :
    cidr => id
  }
}