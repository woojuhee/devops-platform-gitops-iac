variable "project_name" {
  description = "Prefix used for AWS resource names."
  type        = string
  default     = "gitops-ec2"
}

variable "region" {
  description = "AWS region."
  type        = string
  default     = "ap-northeast-2"
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "t3.micro"
}

variable "vpc_cidr" {
  description = "VPC CIDR block."
  type        = string
  default     = "10.30.0.0/16"
}

variable "subnet_cidr" {
  description = "Public subnet CIDR block."
  type        = string
  default     = "10.30.1.0/24"
}

variable "allowed_inbound_rules" {
  description = "Inbound firewall rules for the EC2 security group."
  type = list(object({
    description = string
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_block  = string
  }))
  default = [
    {
      description = "SSH"
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      cidr_block  = "0.0.0.0/0"
    }
  ]
}

variable "tags" {
  description = "Optional tags."
  type        = map(string)
  default = {
    environment = "portfolio"
    managed_by  = "terraform"
  }
}
