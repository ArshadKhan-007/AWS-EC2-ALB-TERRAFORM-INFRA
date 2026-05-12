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
