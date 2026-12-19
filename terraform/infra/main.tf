terraform {
  required_version = ">= 1.10"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket       = "tfstate-301797307166-ap-southeast-2"
    key          = "lambda-hello/terraform.tfstate"
    region       = "ap-southeast-2"
    encrypt      = true
    use_lockfile = true # native S3 locking
  }
}

provider "aws" {
  region = "ap-southeast-2"
  default_tags {
    tags = {
      Project     = "hello-lambda"
      Environment = terraform.workspace
    }
  }
}

locals {
  name = "hello-${terraform.workspace}" # hello-dev, hello-staging, hello-prod
}

data "aws_availability_zones" "available" {
  state = "available"
}

module "vpc" {
  source = "../modules/vpc"
  name   = local.name
  cidr   = var.vpc_cidr
  azs    = slice(data.aws_availability_zones.available.names, 0, 2)
}

module "ecr" {
  source = "../modules/ecr"
  name   = local.name
}

module "iam" {
  source = "../modules/iam"
  name   = local.name
}

module "lambda" {
  source      = "../modules/lambda"
  name        = local.name
  image_uri   = "${module.ecr.repository_url}:${var.image_tag}"
  role_arn    = module.iam.role_arn
  memory_size = var.memory_size
  timeout     = var.timeout
}

module "apigw" {
  source        = "../modules/apigw"
  name          = local.name
  function_name = module.lambda.function_name
  invoke_arn    = module.lambda.invoke_arn
}

output "api_url" { value = module.apigw.url }
output "ecr_repo" { value = module.ecr.repository_url }