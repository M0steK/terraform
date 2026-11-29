variable "users" {
  description = "Map of IAM users and their role assignments"
  type = map(object({
    role = string
  }))

  default = {
    "cloud-admin"  = { role = "admin" }
    "sec-auditor"  = { role = "auditor" }
    "dev-engineer" = { role = "developer" }
  }
}
