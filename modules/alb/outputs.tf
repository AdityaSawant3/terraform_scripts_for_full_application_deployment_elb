output "vpc_id" {
    value = aws_vpc.deployment_project_vpc_2026.id
}

output "public_subnets" {
    value = [
        aws_vpc.public_subnet_1.id, 
        aws_vpc.public_subnet_2.id
    ]
}

output "lb_sg_id" {
  value = aws_security_group.lb_sg.id
}