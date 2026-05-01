output "vpc_id"          { 
    description = "ID of the created VPC"
    value = aws_vpc.this.id 
}
output "private_subnets" { 
    description = "IDs of the private subnets"
    value = aws_subnet.private[*].id 
}
output "public_subnets"  { 
    description = "IDs of the public subnets"
    value = aws_subnet.public[*].id 
}

output "endpoint_sg_id" {
  value = aws_security_group.privatelink_sg.id
}