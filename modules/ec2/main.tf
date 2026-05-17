# EC2 Instance 1
resource "aws_instance" "ec2_1" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.private_subnet_1_id
  key_name               = var.key_name
  vpc_security_group_ids = [var.ec2_sg_id]

  # user_data = file("${path.root}/../../userdata/ec2-1.sh")

  tags = {
    Name = "${var.environment}-ec2-1"
  }

  root_block_device {
    volume_size = var.ec2_root_volume_size
    volume_type = var.ec2_root_volume_type

    tags = {
      Name = "${var.environment}-ec2-1-root"
    }
  }

}

# EC2 Instance 2
resource "aws_instance" "ec2_2" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.private_subnet_2_id
  key_name               = var.key_name
  vpc_security_group_ids = [var.ec2_sg_id]

  # user_data = file("${path.root}/../../userdata/ec2-2.sh")

  tags = {
    Name = "${var.environment}-ec2-2"
  }

  root_block_device {
    volume_size = var.ec2_root_volume_size
    volume_type = var.ec2_root_volume_type

    tags = {
      Name = "${var.environment}-ec2-2-root"
    }
  }
}
