output "alb_dns_name" {
  value = module.alb.alb_dns_name
}

output "ec2_1_public_ip" {
  value = module.ec2.ec2_1_public_ip
}

output "ec2_2_public_ip" {
  value = module.ec2.ec2_2_public_ip
}

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "private_subnet_1_id" {
  value = module.vpc.private_subnet_1_id
}

output "private_subnet_2_id" {
  value = module.vpc.private_subnet_2_id
}

output "public_subnet_1_id" {
  value = module.vpc.public_subnet_1_id
}

output "public_subnet_2_id" {
  value = module.vpc.public_subnet_2_id
}
