variable "name" {
  description = "Prefix for resource names"
  type        = string
}

# ab "vpc_id" naam ka variable likho, bilkul upar jaisa

variable "vpc_id" {
  description = "VPC where the security group is created"
  type        = string
}