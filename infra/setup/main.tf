terraform {
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version: "5.23.0"
        }
    }
    backend "s3" {
        bucket = "siran-devops-recipe-app-api-tf-state"
        key = "tf-state-setup"
        region = "ap-south-1"
        encrypt = true
        dynamodb_table = "siran-devops-recipe-app-api-tf-lock"
    }
}

provider "aws" {
    region = "ap-south-1"

    default_tags {
      tags = {
        Environment = terraform.workspace
        Project = var.project
        Contact = var.contact
        ManagedBy = "Terraform/setup"
      }
    }
}