# VPC Module
module "vpc" {
  source = "../../modules/vpc"

  environment = var.environment
  vpc_cidr    = var.vpc_cidr

  public_subnet_1_cidr = var.public_subnet_1_cidr
  public_subnet_2_cidr = var.public_subnet_2_cidr

  private_subnet_1_cidr = var.private_subnet_1_cidr
  private_subnet_2_cidr = var.private_subnet_2_cidr

  az_1 = var.az_1
  az_2 = var.az_2


}

# Security Group Module
module "sg" {
  source = "../../modules/security-group"

  environment = var.environment
  vpc_id      = module.vpc.vpc_id
}

# EC2 Module
module "ec2" {
  source = "../../modules/ec2"

  environment = var.environment

  ami_id        = var.ami_id
  instance_type = var.instance_type

  private_subnet_1_id = module.vpc.private_subnet_1_id
  private_subnet_2_id = module.vpc.private_subnet_2_id

  ec2_sg_id = module.sg.ec2_sg_id

  ec2_root_volume_size = var.ec2_root_volume_size
  ec2_root_volume_type = var.ec2_root_volume_type

  key_name = var.key_name
}

# ALB Module
module "alb" {
  source = "../../modules/alb"

  environment = var.environment

  vpc_id = module.vpc.vpc_id

  public_subnet_1_id = module.vpc.public_subnet_1_id
  public_subnet_2_id = module.vpc.public_subnet_2_id

  alb_sg_id = module.sg.alb_sg_id

  ec2_1_id = module.ec2.ec2_1_id
  ec2_2_id = module.ec2.ec2_2_id
}
