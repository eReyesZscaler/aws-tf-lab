resource "aws_eip" "zpa_connector" {
  count    = var.instance_count
  instance = aws_instance.zpa_connector[count.index].id
  domain   = "vpc"

  depends_on = [aws_internet_gateway.main]

  tags = { Name = "${local.name_prefix}-eip-${count.index + 1}" }
}

resource "aws_eip" "ailab" {
  count    = var.instance_count
  instance = aws_instance.ailab[count.index].id
  domain   = "vpc"

  depends_on = [aws_internet_gateway.main]

  tags = { Name = "${local.name_prefix}-eip-${count.index + 1}" }
}

resource "aws_eip" "webserver" {
  count    = var.instance_count
  instance = aws_instance.webserver[count.index].id
  domain   = "vpc"

  depends_on = [aws_internet_gateway.main]

  tags = { Name = "${local.name_prefix}-eip-${count.index + 1}" }
}