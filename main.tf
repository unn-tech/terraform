
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

resource "aws_ecr_repository" "my_ecr" {
  name                 = "terraform-ecr-demo"
  image_tag_mutability = "MUTABLE"
  force_delete         = true

  image_scanning_configuration {
    scan_on_push = true
  }

  encryption_configuration {
    encryption_type = "AES256"
  }

  tags = {
    Name        = "terraform-ecr-demo"
    Environment = "Dev"
    ManagedBy   = "Terraform"
  }
}

output "ecr_repository_url" {
  value = aws_ecr_repository.my_ecr.repository_url
}
