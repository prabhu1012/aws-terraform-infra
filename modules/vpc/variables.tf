variable "name" { # input ka naam
  description = "Prefix for resource names"
  type        = string # text hona chahiye
}

variable "vpc_cidr" {
  description = "IP range of the VPC"
  type        = string # jaise "10.0.0.0/16"
}

variable "azs" {
  description = "Availability zones"
  type        = list(string) # text ki list: ["ap-south-1a", "ap-south-1b"]
}

variable "public_subnet_cidrs" {
  description = "IP ranges of public subnets"
  type        = list(string) # har public subnet ka ek CIDR
}

variable "private_subnet_cidrs" {
  description = "IP ranges of private subnets"
  type        = list(string)
}