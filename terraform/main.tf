terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

# One resource, no dependencies: the customer database is reachable from the internet and stores data unencrypted.
resource "aws_db_instance" "customers" {
  identifier                  = "customers-db"
  engine                      = "postgres"
  engine_version              = "16.3"
  instance_class              = "db.t3.medium"
  allocated_storage           = 50
  username                    = "app_admin"
  manage_master_user_password = true

  publicly_accessible = true
  storage_encrypted   = false

  skip_final_snapshot = true
}
