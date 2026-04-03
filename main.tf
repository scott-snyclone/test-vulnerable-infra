terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Hardcoded credentials — should use IAM roles or env vars
provider "aws" {
  region     = "us-east-1"
  access_key = "AKIAFAKEACCESSKEY03"
  secret_key = "mN5pR8sT2vX1yA4bD7fG0hK3jL6qU9wZ"
}

resource "aws_s3_bucket" "data" {
  bucket = "my-company-data-bucket"
}

# Public read — no access control
resource "aws_s3_bucket_acl" "data" {
  bucket = aws_s3_bucket.data.id
  acl    = "public-read"
}

resource "aws_db_instance" "main" {
  identifier        = "prod-db"
  engine            = "postgres"
  engine_version    = "14.1"
  instance_class    = "db.t3.micro"
  db_name           = "appdb"
  username          = "dbadmin"
  password          = "SuperSecret123!"
  allocated_storage = 20

  # No encryption, no deletion protection
  storage_encrypted   = false
  deletion_protection = false
  publicly_accessible = true

  skip_final_snapshot = true
}

resource "aws_security_group" "open" {
  name = "allow-all"

  ingress {
    from_port   = 0
    to_port     = 65535
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
