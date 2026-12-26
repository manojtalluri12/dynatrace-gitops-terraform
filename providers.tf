terraform {
  required_version = ">= 1.11.0"

  required_providers {
    dynatrace = {
      source  = "dynatrace-oss/dynatrace"
      version = "~> 1.0"
    }
  }

  backend "s3" {
    bucket       = "dynatrace-tf-state-manoj"
    key          = "dynatrace/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}

provider "dynatrace" {}
