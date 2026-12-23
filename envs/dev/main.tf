module "vpc" {
  source = "../../modules/vpc" # sancha kahan hai

  name                 = "dev"
  vpc_cidr             = "10.0.0.0/16"
  azs                  = ["ap-south-1a", "ap-south-1b"]
  public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs = ["10.0.11.0/24", "10.0.12.0/24"]
}

module "security_group" {
  source = "../../modules/security-group"

  name   = "dev"
  vpc_id = module.vpc.vpc_id # VPC module ka output yahan input bana
}

module "ec2" {
  source = "../../modules/ec2"

  name              = "dev"
  subnet_id         = module.vpc.public_subnet_ids[0] # pehla public subnet
  security_group_id = module.security_group.web_sg_id # hamara guard
}