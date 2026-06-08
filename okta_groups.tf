resource "okta_group" "all_users" {
  name        = "All Users"
  description = "All users in the company, including contractors"
}

# shorten to eng?
resource "okta_group" "engineering" {
  name        = "Engineering"
  description = "Engineering department users"
}

#shorten to ops?
resource "okta_group" "operations" {
  name        = "Operations"
  description = "Operations department users"
}

resource "okta_group" "contractors" {
  name        = "Contractors"
  description = "All users employed under contract"
}