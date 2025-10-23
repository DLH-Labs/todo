variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}

variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  default = "10.0.1.0/24"
}

variable "rds_subnet_cidr" {
  default = "10.0.3.0/24"
}
variable "tags" {
  description = "A map of tags to assign to all resources."
  type        = map(string)
  default = {
    Project = "checklist"
  }
}
variable "resource_group_name" {
  description = "Name of the AWS Resource Group for checklist applications."
  type        = string
  default     = "checklist-resource-group"
}
variable "ecr_repository_name" {
  description = "Name of the ECR repository"
  type        = string
  default     = "devsecops-repo/checklist"
}

variable "service_name" {
  description = "App Runner service name"
  type        = string
  default     = "checklist"
}

variable "image_tag" {
  description = "Image tag to deploy"
  type        = string
  default     = "latest"
}

variable "application_name" {
  description = "The name of the application"
  type        = string
  default     = "checklist"
}

variable "apprunner_vpc_connector_arn" {
  description = "The ARN of the VPC Connector for App Runner"
  type        = string
  default     = "arn:aws:apprunner:us-east-1:298367967945:vpcconnector/apprunner-vpc-connector/1/40b84d2ec57348049747eded19884177"
}

variable "db_user" {
  description = "The database username"
  type        = string
  default     = "admin"
}

variable "db_password" {
  description = "The database password"
  type        = string
  default     = "changeme123!"
  sensitive   = true
}

variable "db_name" {
  description = "The database name"
  type        = string
  default     = "checklist-app"
}

variable "db_initialize_mode" {
  description = "The database initialization mode"
  type        = string
  default     = "always"
}

variable "db_profile" {
  description = "The database profile"
  type        = string
  default     = "default"
}
variable "db_url" {
  description = "The database URL"
  type        = string
  default     = "default"
}