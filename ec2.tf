# ── EC2 Instances ──────────────────────────────────────────────────────────

resource "aws_instance" "zpa_connector" {
  count = var.instance_count
  ami                    = data.aws_ami.zpa_appconnector.id
  instance_type          = "t3.medium"  # Zscaler recommended minimum
  monitoring = true

  subnet_id              = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.zpa_connector.id]
  key_name               = aws_key_pair.main.key_name  
  user_data = file("${path.module}/userdata/appconnector.tpl")


  lifecycle {
    create_before_destroy = true
    ignore_changes        = [ami] # prevent replacement on new AMI releases

  }

  tags = { Name = "${local.name_prefix}-zpa_connector-${count.index + 1}" }
}

  resource "time_sleep" "wait_for_console" {
  depends_on      = [aws_instance.zpa_connector]
  create_duration = "5s"  # Adjust if your AMI takes longer to boot
}

resource "aws_instance" "ailab" {
  count = var.instance_count

  ami                    = var.ami_id
  instance_type          = "t3.medium" 
  subnet_id              = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.ailab.id]
  key_name               = aws_key_pair.main.key_name  

  user_data = file("${path.module}/userdata/aitoolbox.tpl")

  lifecycle {
    create_before_destroy = true
  }

  tags = { Name = "${local.name_prefix}-ailab-${count.index + 1}" }
}

resource "aws_instance" "webserver" {
  count = var.instance_count

  ami                    = var.ami_id
  instance_type          = "t3.micro"  
  subnet_id              = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.webserver.id]
  key_name               = aws_key_pair.main.key_name  

  user_data = <<-EOF
    #!/bin/bash
    yum update -y
    amazon-linux-extras install nginx1 -y
    systemctl enable nginx
    systemctl start nginx
  EOF

  lifecycle {
    create_before_destroy = true
  }

  tags = { Name = "${local.name_prefix}-webserver-${count.index + 1}" }
}

data "aws_ami" "zpa_appconnector" {
  most_recent = true
  owners      = ["aws-marketplace"]

  filter {
    name   = "name"
    values = ["zpa-connector-el9-*"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

