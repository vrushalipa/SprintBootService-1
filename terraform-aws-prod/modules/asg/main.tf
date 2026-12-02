resource "aws_launch_template" "app" {

  name_prefix = "prod-app"

  image_id = "ami-01e4a7224fcbfe81f"

  instance_type = "c7i-flex.large"

  vpc_security_group_ids = [
    var.app_sg
  ]
}

resource "aws_autoscaling_group" "asg" {

  desired_capacity = 2

  max_size = 5

  min_size = 2

  vpc_zone_identifier = var.private_app_subnets

  target_group_arns = [
    var.target_group_arn
  ]

  launch_template {

    id = aws_launch_template.app.id

    version = "$Latest"
  }
}
