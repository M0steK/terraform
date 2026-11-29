provider "aws" {
  region = "eu-north-1"
}

module "users" {
  source   = "../../modules/landing-zone/iam-user"
  for_each = var.users

  user_name = each.key
}

resource "aws_iam_policy" "cloudwatch_read_only" {
  name   = "cloudwatch-read-only"
  policy = data.aws_iam_policy_document.cloudwatch_read_only.json
}

resource "aws_iam_policy" "cloudwatch_full_access" {
  name   = "cloudwatch-full-access"
  policy = data.aws_iam_policy_document.cloudwatch_full_access.json
}

resource "aws_iam_user_policy_attachment" "cloudwatch_full_access" {
  for_each = {
    for name, user in var.users : name => user if user.role == "admin"
  }

  user       = module.users[each.key].user_name
  policy_arn = aws_iam_policy.cloudwatch_full_access.arn
}

resource "aws_iam_user_policy_attachment" "cloudwatch_read_only" {
  for_each = {
    for name, user in var.users : name => user if user.role != "admin"
  }

  user       = module.users[each.key].user_name
  policy_arn = aws_iam_policy.cloudwatch_read_only.arn
}
