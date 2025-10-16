terraform {
  backend "s3" {
    bucket = "471112809917-bucket-state-file" ########################## ADD Bucket name here
    key    = "terraform.eks.tfstate"
    region = "ap-south-1"
  }
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region
}