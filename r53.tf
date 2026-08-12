# Route53 Private Hosted Zone
resource "aws_route53_zone" "internal" {
  name = var.domain_name
  vpc {
    vpc_id = aws_vpc.main.id
  }
  tags = { Name = "${local.name_prefix}-internal-zone" }
}

# A record — point a hostname to a private IP
resource "aws_route53_record" "zpa_connector" {
  zone_id = aws_route53_zone.internal.zone_id
  name    = "appconnector.${var.domain_name}"
  type    = "A"
  ttl     = 300
  records = [aws_instance.zpa_connector[0].private_ip]
}

# A record with multiple values (round-robin)
resource "aws_route53_record" "robot" {
  zone_id = aws_route53_zone.internal.zone_id
  name    = "robot.${var.domain_name}"
  type    = "A"
  ttl     = 300
  records = aws_instance.ailab[*].private_ip
}

# A record with multiple values (round-robin)
resource "aws_route53_record" "litellm" {
  zone_id = aws_route53_zone.internal.zone_id
  name    = "litellm.${var.domain_name}"
  type    = "A"
  ttl     = 300
  records = aws_instance.ailab[*].private_ip
}


# A record with multiple values (round-robin)
resource "aws_route53_record" "aitoolbox" {
  zone_id = aws_route53_zone.internal.zone_id
  name    = "aitoolbox.${var.domain_name}"
  type    = "A"
  ttl     = 300
  records = aws_instance.ailab[*].private_ip
}

# A record with multiple values (round-robin)
resource "aws_route53_record" "webserver" {
  zone_id = aws_route53_zone.internal.zone_id
  name    = "site.${var.domain_name}"
  type    = "A"
  ttl     = 300
  records = aws_instance.webserver[*].private_ip
}
