terraform {
  backend "s3" {
    bucket = "superbloom-terraform-state"
    key    = "state/terraform.tfstate"
    region = "ap-east-1"
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.92"
    }
  }

  required_version = ">= 1.2"
}

provider "aws" {
  region = var.aws_region
}
