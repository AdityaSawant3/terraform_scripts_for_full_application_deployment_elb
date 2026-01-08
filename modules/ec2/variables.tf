variable "ami_id" {
    type = string
}

variable "instance_type" {
    type = string
    default = "t3.micro"
}

variable "key_name" {
    type = string
    sensitive = true
}

variable "my_ip" {
    type = string
}

variable "ami_id" {}
variable "instance_type" {}
variable "key_name" {}
variable "my_ip" {}
variable "alb_sg_id" {}
variable "target_group_arn" {}
variable "public_subnets" {}
variable "vpc_id" {}
