
resource "aws_instance" "app" {
 
  ami           = var.ami_id
  instance_type = "t3.micro"
 
  subnet_id = var.subnet_id
 
  vpc_security_group_ids = [
    var.sg_id
  ]
 
  tags = {
    Name = "application-server"
  }
}

