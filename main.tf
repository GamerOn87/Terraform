terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.16.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
  # NO especificar access_key/secret_key aquí
  # Terraform los detectará automáticamente
}
resource "aws_instance" "Linux_2023" {
    ami     ="ami-0955d1e82085ce3e8"
    instance_type = "t3.micro"

    metadata_options {
      http_endpoint               = "enabled"
      http_tokens                 = "required"  # ✅ Obligatorio para IMDSv2
      http_put_response_hop_limit = 2
      instance_metadata_tags      = "enabled"
  }

  tags = {
    Name = "Linux_2023"
  }
}