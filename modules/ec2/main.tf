# Import modules.
module "vpc" {
  source = "./modules/vpc"
}

module "alb" {
  source = "./modules/alb"
}

# Launch template
resource "aws_launch_template" "asg_lt" {
  name          = "asg_launch_template"
  image_id      = var.ami_id
  instance_type = var.instance_type

  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.allow_ssh.id]     # list of SG IDs

  user_data = filebase64("${path.module}/example.sh")

  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "asg-instance"
    }
  }
}

# ASG.
resource "aws_autoscaling_group" "asg" {
  name                      = "asg"
  max_size                  = 5
  min_size                  = 2
  desired_capacity          = 4
  health_check_type         = "ELB"
  health_check_grace_period = 300
  force_delete              = true

  vpc_zone_identifier = module.vpc.public_subnets

  target_group_arns = [module.alb.tg_arn]  # output from alb module

  launch_template {
    id      = aws_launch_template.asg_lt.id
    version = "$Latest"
  }

  tag {
    key                 = "Name"
    value               = "asg-instance"
    propagate_at_launch = true
  }
}

# Create security group for the instances.
resource "aws_security_group" "allow_ssh" {
  name        = "allow_ssh"
  description = "Allow SSH inbound traffic."
  vpc_id      = module.vpc.vpc_id

  ingress {
    from_port        = 22
    to_port          = 22
    protocol         = "tcp"
    cidr_blocks      = [var.my_ip]
  }

  ingress {
    description = "HTTP from ALB"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    security_groups = [module.alb.lb_sg_id]  # ALB security group ID
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "allow_ssh"
  }
}