resource "aws_security_group" "web" {
  name        = "${var.name}-web-sg"
  description = "Allow web traffic"
  vpc_id      = var.vpc_id
  tags = {
    Name = "${var.name}-web-sg"
  }
}

# 2. KAUN ANDAR AA SAKTA HAI
resource "aws_vpc_security_group_ingress_rule" "web" { # ingress = andar aana
  for_each = { http = 80, https = 443 }                # 2 niyam banenge

  security_group_id = aws_security_group.web.id # kis guard ka niyam
  cidr_ipv4         = "0.0.0.0/0"               # koi bhi aa sakta hai
  ip_protocol       = "tcp"
  from_port         = each.value # 80, phir 443
  to_port           = each.value
}

# 3. KAUN BAHAR JA SAKTA HAI
resource "aws_vpc_security_group_egress_rule" "all" { # egress = bahar jaana
  security_group_id = aws_security_group.web.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # sab allowed
}