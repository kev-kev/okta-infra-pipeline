terraform {
  required_providers {
    okta = {
      source = "okta/okta"
      version = "~> 6.11.0"
    }
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Configure the Okta Provider
provider "okta" {
  org_name = var.okta_org_name
  base_url = "okta.com"
  client_id = var.okta_client_id
  private_key_id = var.okta_private_key_id
  private_key = var.okta_private_key
  scopes = ["okta.groups.manage", "okta.policies.manage", "okta.apps.manage"]
}

#Configure the AWS Provider
provider "aws" {
  region = "us-east-1"
}