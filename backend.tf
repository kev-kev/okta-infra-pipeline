terraform {
# state is remotely stored in s3 with locking to account for idempotency
# mention something about encryption here too?
  backend "s3" {
    bucket = "tf-state"
    key    = "okta-infra/terraform.tfstate"
    region = "us-east-1"
    use_lockfile = true
    encrypt = true
  }
}
