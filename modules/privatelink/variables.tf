variable "vpc_id" {
  type        = string
  description = "The ID of the VPC"
}

variable "external_service_name" {
  type        = string
  description = "The provider's service name"
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "List of private subnet IDs"
}

variable "endpoint_sg_id" {
  type        = string
  description = "Security group ID for the endpoint"
}


