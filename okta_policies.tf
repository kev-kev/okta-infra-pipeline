resource "okta_policy_password" "default" {
  name = "Default Password Policy"
  description = "Password policy applied to all users. Security questions disabled in favor of email recovery."
  status = "ACTIVE"
  groups_included = [okta_group.all_users.id]

  # Password strength
  password_min_length = 12
  password_min_lowercase = 1
  password_min_uppercase = 1
  password_min_number = 1
  password_min_symbol = 1
  password_exclude_username = true
  password_dictionary_lookup = true

  # Expiry and history
  password_max_age_days = 90
  password_expire_warn_days = 14
  password_history_count = 4

  # Lockout
  password_max_lockout_attempts = 10
  password_auto_unlock_minutes = 60
  password_show_lockout_failures = false
  password_lockout_notification_channels = ["EMAIL"]

  # Recovery
  email_recovery = "ACTIVE"
  sms_recovery = "INACTIVE"
  question_recovery = "INACTIVE"
}

resource "okta_policy_rule_password" "default" {
  policy_id = okta_policy_password.default.id
  name = "Default Password Rule"
  status = "ACTIVE"
  password_change = "ALLOW"
  password_reset = "ALLOW"
  password_unlock = "ALLOW"
}

resource "okta_policy_signon" "default" {
  name = "Default Signon Policy"
  status = "ACTIVE"
  description = "MFA required, medium device trust window, 1 day sessions"
  groups_included = [okta_group.all_users.id]
  priority = 2
}

resource "okta_policy_signon" "contractors" {
  name = "Contractor Signon Policy"
  status = "ACTIVE"
  description = "MFA required every sign-in, no device trust, shorter sessions"
  groups_included = [okta_group.contractors.id]
  priority = 1
}

resource "okta_policy_rule_signon" "default" {
  name = "Default Signon Rule"
  status = "ACTIVE"
  policy_id = okta_policy_signon.default.id
  mfa_required = true
  mfa_remember_device = true
  mfa_lifetime = 720
  session_lifetime = 1440
  session_persistent = false
  access = "ALLOW"
}

resource "okta_policy_rule_signon" "contractors" {
  name = "Contractor Signon Rule"
  status = "ACTIVE"
  policy_id = okta_policy_signon.contractors.id
  mfa_required = true
  mfa_remember_device = false
  mfa_lifetime = 0  # forces re-auth every session
  session_lifetime = 480 
  session_persistent = false
  access = "ALLOW"
}