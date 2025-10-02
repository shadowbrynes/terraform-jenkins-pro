variable "region" {
  description = "The AWS region"
  default     = "us-east-1"
}

variable "ami" {
  description = "AMI to be used for EC2 instances"
  default     = "ami-0360c520857e3138f"
}

variable "key_name" {
  description = "The AWS keypair name"
  default     = "godwin01.pem"
}

