variable "aws_region" {
  description = "AWS region to deploy resources in."
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "A short name used to prefix/tag every resource."
  type        = string
  default     = "ereyes-aws-lab"
}

variable "environment" {
  description = "Deployment environment (e.g. dev, staging, prod)."
  type        = string
  default     = "dev"
}

variable "domain_name" {
  description = "DNS Zone/Domain for R53"
  type        = string
  default     = "ereyeslab.internal"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet."
  type        = string
  default     = "10.0.1.0/24"
}

variable "availability_zone" {
  description = "AZ for the public subnet."
  type        = string
  default     = "us-east-1a"
}

variable "instance_count" {
  description = "Number of EC2 instances to launch."
  type        = number
  default     = 1
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "ami_id" {
  description = "AMI ID for Amazon Linux 2 in the selected region."
  type        = string
  default     = "ami-0c02fb55956c7d316" # Amazon Linux 2, us-east-1
}

variable "key_name" {
  description = "Existing EC2 Key Pair name for SSH. Leave empty to skip."
  type        = string
  default     = ""
}

variable "common_tags" {
  type    = map(string)
  default = {}
}

variable "key_pair_name" {
  description = "Name for the EC2 Key Pair."
  type        = string
  default     = "aws-lab-keypair"
}