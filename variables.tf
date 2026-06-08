variable "okta_org_name" {
  description = "Okta org subdomain / tenant identifier"
  type        = string
}

variable "okta_client_id" {
  description = "Client ID for Okta OAuth in Terraform authn"
  type        = string
  sensitive = true
}

variable "okta_private_key_id" {
  description = "Key ID of private key registered on Okta OAuth"
  type        = string
  sensitive = true
}

variable "okta_private_key" {
  description = "Private key used to sign OAuth client assertions for Terraform authn"
  type = string
  sensitive = true
}
