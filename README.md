# okta-infra-pipeline

A CI/CD pipeline for managing Okta identity configuration and AWS infrastructure via Terraform and GitHub Actions.


## Overview

This project manages two categories of infrastructure through a single pipeline:

- **Okta**: Groups, SAML app integrations, group-to-app assignments, and sign-on/password policies
- **AWS**: A least privilege EC2 bastion host with associated security group and role


## Prerequisites
- S3 bucket provisioned for Terraform state
- GitHub Actions secrets configured
- Okta OAuth 2.0 service app created with appropriate scopes
- AWS IAM user or role with permissions to manage EC2 and IAM resources


## Pipeline

On pull request open/update:
1. `terraform fmt --check`- enforces formatting
2. `terraform validate`- catches syntax errors
3. `tflint`- provider-specific best practice checks
4. `tfsec`- static security analysis
5. `terraform plan`- previews changes against current state

On merge to main:
1. Steps 1-5 above run again against current state
2. `terraform apply`- applies changes if all checks pass


## Okta Configuration

**Groups:** All Users, Engineering, Operations, Contractors

**Apps and access:**

| App | All Users | Engineering | Operations | Contractors |
|-----|-----------|-------------|------------|-------------|
| Slack | ✓ | ✓ | ✓ | ✓ |
| GitHub | | ✓ | read | |
| AWS IAM Identity Center | | ✓ | | |

**Policies:**
- Password policy applied to all users: 12 character minimum, dictionary check, 90 day expiry, email recovery only (security questions disabled as a weak recovery vector)
- Sign-on policy for contractors: MFA required every session, no device trust, 8 hour sessions
- Default sign-on policy: MFA required, 12 hour device trust window, 24 hour sessions


## AWS Configuration

An EC2 bastion host providing a single controlled entry point to private infrastructure. SSH access restricted to port 22; in production this would be locked to a VPN or office IP range rather than 0.0.0.0/0. The IAM role attached to the instance has no permissions by default, following principles of least privilege.

The bastion connects the Okta and AWS sides of this pipeline- in prod, access to the bastion would be gated by Okta via AWS Client VPN or IAM Identity Center, so IdP authentication is required before network access is granted.


## State Management

Terraform state is stored remotely in S3 with native S3 locking (`use_lockfile = true`) to prevent concurrent applies. State is encrypted at rest. The S3 bucket must be provisioned before running `terraform init`.


## Secrets and Environment Variables

Credentials are never hardcoded. The following GitHub Actions secrets must be configured before running the pipeline:

- `AWS_ACCESS_KEY_ID`
- `AWS_SECRET_ACCESS_KEY`
- `OKTA_ORG_NAME`
- `OKTA_CLIENT_ID`
- `OKTA_PRIVATE_KEY_ID`
- `OKTA_PRIVATE_KEY`

For local development, set these values in a `.env` file at the project root. This file is excluded from version control via `.gitignore`.


## Design Notes

- App resources use OIN preconfigured templates where available. OIN identifier strings should be checked against the Okta Integration Network catalog before deploying.
- Team-based groups are used for simplicity. In production, entitlement-based group naming (`snowflake_read`, `aws_console_access`) is preferable for auditability and to avoid hardcoded exceptions as the org scales.
- The `amazon_aws_sso` preconfigured app handles the Okta side of the AWS IAM Identity Center integration. The AWS side must also be configured to trust Okta as an external identity provider.
- Since this pipeline requires valid AWS credentials and a provisioned S3 bucket, the Terraform Init step will fail without these configured as GitHub Actions secrets.

## Future Considerations

- Slack notifications on pipeline events (failed apply, successful deploy, detected drift)
- AI-generated summaries of Terraform plan output posted to PRs to reduce the risk of blindly approving destructive changes
- Scheduled drift detection via cron-triggered plan to catch out-of-band changes