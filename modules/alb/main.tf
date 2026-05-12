# Application Load Balancer
resource "aws_lb" "alb" {
  name               = "${var.environment}-alb"
  internal           = false
  load_balancer_type = "application"

  security_groups = [var.alb_sg_id]

  subnets = [
    var.public_subnet_1_id,
    var.public_subnet_2_id
  ]

  tags = {
    Name = "${var.environment}-alb"
  }
}


# Target Group
resource "aws_lb_target_group" "tg" {
  name     = "${var.environment}-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = var.vpc_id

  health_check {
    path                = "/"
    protocol            = "HTTP"
    matcher             = "200"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 2
  }

  tags = {
    Name = "${var.environment}-tg"
  }
}

# Target Group Attachment EC2-1
resource "aws_lb_target_group_attachment" "ec2_1_attach" {
  target_group_arn = aws_lb_target_group.tg.arn
  target_id        = var.ec2_1_id
  port             = 80
}

# Target Group Attachment EC2-2
resource "aws_lb_target_group_attachment" "ec2_2_attach" {
  target_group_arn = aws_lb_target_group.tg.arn
  target_id        = var.ec2_2_id
  port             = 80
}

# Listener
resource "aws_lb_listener" "listener" {
  load_balancer_arn = aws_lb.alb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.tg.arn
  }
}
