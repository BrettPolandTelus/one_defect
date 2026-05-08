terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

variable "environment" {
  type        = string
  description = "Deployment environment (e.g. dev, staging, prod)"
}

variable "project" {
  type        = string
  description = "Project identifier used in resource naming"
}

variable "aws_region" {
  type        = string
  description = "AWS region where resources will be created"
  default     = "ca-central-1"
}

variable "deletion_window_in_days" {
  type        = number
  description = "Number of days before KMS key deletion is finalized"
  default     = 30
}

locals {
  name_prefix = "${var.project}-${var.environment}"
  common_tags = {
    Project     = var.project
    Environment = var.environment
    ManagedBy   = "terraform"
  }
}

resource "aws_kms_key" "rds_encryption" {
  description             = "KMS key for RDS instance encryption in ${var.environment}"
  deletion_window_in_days = var.deletion_window_in_days
  enable_key_rotation     = true

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-rds-kms-key"
  })
}

resource "aws_kms_alias" "rds_encryption" {
  name          = "alias/${local.name_prefix}-rds"
  target_key_id = aws_kms_key.rds_encryption.key_id
}

output "kms_key_id" {
  description = "ID of the KMS key used for RDS encryption"
  value       = aws_kms_key.rds_encryption.key_id
}

output "kms_key_arn" {
  description = "ARN of the KMS key used for RDS encryption"
  value       = aws_kms_key.rds_encryption.arn
}
