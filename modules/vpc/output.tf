output "vpc_id" {
  value = aws_vpc.this.id # aage EC2, ALB ko chahiye hoga
}

output "public_subnet_ids" {
  value = aws_subnet.public[*].id # [*] = saare subnets ki id
}

output "private_subnet_ids" {
  value = aws_subnet.private[*].id
}