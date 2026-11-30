terraform {
  cloud {
    hostname     = "app.eu.terraform.io"
    organization = "alex-kravchenko-inc"

    workspaces {
      name = "learning-terraform"
    }
  }

  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }
}

provider "aws" {
  region = var.aws_region
}
