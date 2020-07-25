variable "aws_region" {
  type    = string
  default = "us-west-2"
}

variable "project_name" {
  type    = string
  default = "aws-multi-region-dr"
}

variable "environment" {
  type    = string
  default = "secondary"
}