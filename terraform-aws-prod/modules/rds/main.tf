dfhuyresource "aws_db_subnet_group" "db" {

  name = "prod-db-group"

  subnet_ids = var.private_db_subnets
}

resource "aws_db_instance" "mysql" {

  identifier     = "prod-mysql"
  engine         = "mysql"
  engine_version = "8.0"

  instance_class = "db.t3.medium"

  allocated_storage = 100

  username = "admin"

  password = var.db_password

  multi_az = true

  db_subnet_group_name = aws_db_subnet_group.db.name

  vpc_security_group_ids = [
    var.rds_sg
  ]

  skip_final_snapshot = true
}
