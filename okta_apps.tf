# Using Okta Integration Network (OIN) preconfigured app template, which
# provides base SAML settings automatically.

# Namespaces for attributes are not included since they default
# to unspecified, which is required by these SPs.

resource "okta_app_saml" "slack" {
  label               = "Slack"
  preconfigured_app   = "slack"
  response_signed     = true
  signature_algorithm = "RSA_SHA256"
  digest_algorithm    = "SHA256"

  attribute_statements {
    name   = "email"
    values = ["user.email"]
  }

  attribute_statements {
    name   = "first_name"
    values = ["user.firstName"]
  }

  attribute_statements {
    name   = "last_name"
    values = ["user.lastName"]
  }

  attribute_statements {
    name         = "groups"
    type         = "GROUP"
    filter_type  = "REGEX"
    filter_value = ".*"
  }
}

# The actual name of the app in the OIN might be different, but 
# for this exercise I'm leaving it as github.
resource "okta_app_saml" "github" {
  label               = "GitHub"
  preconfigured_app   = "github"
  response_signed     = true
  signature_algorithm = "RSA_SHA256"
  digest_algorithm    = "SHA256"

  attribute_statements {
    name   = "email"
    values = ["user.email"]
  }

  attribute_statements {
    name   = "first_name"
    values = ["user.firstName"]
  }

  attribute_statements {
    name   = "last_name"
    values = ["user.lastName"]
  }

  attribute_statements {
    name         = "groups"
    type         = "GROUP"
    filter_type  = "REGEX"
    filter_value = ".*"
  }
}


# Also need to configure IAM Identity on the AWS side to trust Okta as an IdP.
# Similarly, the app name in the OIN may be different.
resource "okta_app_saml" "aws_iam_identity_center" {
  label               = "AWS IAM Identity Center"
  preconfigured_app   = "amazon_aws_sso"
  response_signed     = true
  signature_algorithm = "RSA_SHA256"
  digest_algorithm    = "SHA256"

  attribute_statements {
    name   = "email"
    values = ["user.email"]
  }

  attribute_statements {
    name   = "first_name"
    values = ["user.firstName"]
  }

  attribute_statements {
    name   = "last_name"
    values = ["user.lastName"]
  }

  attribute_statements {
    name         = "groups"
    type         = "GROUP"
    filter_type  = "REGEX"
    filter_value = ".*"
  }
}