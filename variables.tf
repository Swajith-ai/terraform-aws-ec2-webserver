variable "aws_region" {
  description = "AWS region where all resources will be deployed."
  type        = string
  default     = "ap-south-1"
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "t2.micro"
}

variable "instance_name" {
  description = "Name tag for the EC2 instance."
  type        = string
  default     = "Terraform-WebServer"
}

variable "key_pair_name" {
  description = "Existing AWS Key Pair name used to connect to the EC2 instance."
  type        = string
}

variable "allowed_ssh_ip" {
  description = "Public IP address allowed to access the EC2 instance via SSH."
  type        = string
}