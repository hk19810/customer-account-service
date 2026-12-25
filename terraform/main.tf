provider "aws" {
  region = "us-east-1"
}

resource "aws_db_instance" "customers" {
  engine                      = "postgres"
  instance_class              = "db.t3.micro"
  allocated_storage           = 20
  username                    = "app_admin"
  manage_master_user_password = true

  publicly_accessible = true  # VULNERABLE: the database is reachable from the internet
  storage_encrypted   = false # VULNERABLE: data, snapshots and backups are stored unencrypted
}
