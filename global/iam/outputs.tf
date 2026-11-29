output "users" {
  value = {
    for name, user in module.users : name => user.user_arn
  }

  description = "Map of created IAM user names to their ARNs"
}
