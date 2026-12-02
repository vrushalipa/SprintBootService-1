resource "aws_route53_zone" "zone" {

  name = "example.com"
}

resource "aws_route53_record" "app" {

  zone_id = aws_route53_zone.zone.zone_id

  name = "app.example.com"

  type = "A"

  alias {

    name                   = var.alb_dns
    zone_id                = var.alb_zone_id
    evaluate_target_health = true
  }
}
