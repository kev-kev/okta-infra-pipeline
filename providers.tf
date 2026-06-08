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
  org_name = "[ORG NAME e.g. dev-123456]"
  base_url = "okta.com"
  client_id = "[APP CLIENT_ID]"
  private_key_id = "[PRIVATE KEY ID - KID]"
  private_key = "[PRIVATE KEY]"
  scopes = ["okta.groups.manage", "okta.policies.manage", "okta.apps.manage"]
}

#Configure the AWS Provider
provider "aws" {
  region = "us-east-1"
}