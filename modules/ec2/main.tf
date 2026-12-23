data "aws_ami" "linux" {   # data = banao mat, sirf DHUNDO
  most_recent = true       # sabse naya
  owners      = ["amazon"] # sirf Amazon ka banaya

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"] # Amazon Linux 2023
  }
}

resource "aws_instance" "web" {
  ami                    = data.aws_ami.linux.id
  instance_type          = "t3.micro"
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.security_group_id]
}