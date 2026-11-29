provider "aws" {
  region = "eu-north-1"
}

resource "aws_db_instance" "example" {
  identifier_prefix   = "terraform-prod-db"
  engine              = "mysql"
  allocated_storage   = 10
  instance_class      = "db.t3.micro"
  skip_final_snapshot = true
  db_name             = "example_database_prod"

  username          = var.db_username
  password          = var.db_password
  storage_encrypted = true
}

terraform {
  backend "s3" {
    key = "prod/data-stores/mysql/terraform.tfstate"
  }
}
