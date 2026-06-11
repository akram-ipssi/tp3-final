variable "project_name" {
  default = "tp03"
}

variable "environment" {
  default = "dev"
}

variable "bastion_allowed_cidr" {
  type = string
}

variable "instance_type" {
  default = "t3.micro"
}

variable "public_key_path" {
  default = "~/.ssh/id_rsa.pub"
}

variable "azs" {
  default = ["eu-west-3a", "eu-west-3b"]
}
