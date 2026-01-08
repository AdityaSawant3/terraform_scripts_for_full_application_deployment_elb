output "public_subnets" {
    value = [
        aws_subnet.public_subnet_1.id,
        aws_subnet.public_subnet_2.id
    ]
}

output "tg_id" {
    value = aws_lb_target_group.terraform_tg.arn
}

output "vpc_id" {
    value = aws_vpc.deployment_project_vpc_2026.id
}

output "lb_sg_id" {
  value = aws_security_group.lb_sg.id
}

# Export Launch Template ID
output "launch_template_id" {
  description = "ID of the launch template"
  value       = aws_launch_template.asg_lt.id
}

# Export ASG name
output "asg_name" {
  description = "Name of the Auto Scaling Group"
  value       = aws_autoscaling_group.asg.name
}

# Export EC2 security group ID
output "ec2_sg_id" {
  description = "Security group ID of EC2 instances"
  value       = aws_security_group.allow_ssh.id
}
