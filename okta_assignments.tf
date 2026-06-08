# Slack- all users
resource "okta_app_group_assignment" "slack_all_users" {
  app_id   = okta_app_saml.slack.id
  group_id = okta_group.all_users.id
}

# GitHub- eng
resource "okta_app_group_assignment" "github_engineering" {
  app_id   = okta_app_saml.github.id
  group_id = okta_group.engineering.id
}

# GitHub- ops (read only)
resource "okta_app_group_assignment" "github_operations" {
  app_id   = okta_app_saml.github.id
  group_id = okta_group.operations.id
  profile  = <<JSON
{
  "role": "read"
}
JSON
}

# AWS IAM Identity Center- eng only
resource "okta_app_group_assignment" "aws_engineering" {
  app_id   = okta_app_saml.aws_iam_identity_center.id
  group_id = okta_group.engineering.id
}