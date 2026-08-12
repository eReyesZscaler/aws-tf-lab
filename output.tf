output "vpc_id" {
  value = aws_vpc.main.id
}

output "public_subnet_id" {
  value = aws_subnet.public.id
}


data "aws_instances" "all" {
  filter {
    name   = "instance-state-name"
    values = ["running"]
  }
}

output "instance_ids" {
  value = data.aws_instances.all.id
}


output "instance_publicdns" {
  value = data.aws_instances.all.public_ips
}


# output "instance_public_dns" {
#   value = data.aws_instances.all.public_dns
# }

output "instance_public_ips" {
  value = data.aws_instances.all.public_ips
}

output "key_pair_name" {
  description = "Name of the EC2 Key Pair registered in AWS."
  value       = aws_key_pair.main.key_name
}

output "private_key_path" {
  description = "Local path to the private key PEM file."
  value       = local_file.private_key.filename
}

output "elastic_ips_zpa" {
  description = "Elastic IPs assigned to each instance."
  value       = aws_eip.zpa_connector[*].public_ip
}


output "elastic_ips_ailab" {
  description = "Elastic IPs assigned to each instance."
  value       = aws_eip.ailab[*].public_ip
}

output "elastic_ips_webserver" {
  description = "Elastic IPs assigned to each instance."
  value       = aws_eip.webserver[*].public_ip
}

# resource "null_resource" "zpa_oidc_console_output" {
#   count = var.instance_count

#   depends_on = [time_sleep.wait_for_console]

#   provisioner "local-exec" {
#     command = <<-EOT
#       echo "=== ZPA App Connector OIDC Code: ${aws_instance.zpa_connector[count.index].tags.Name} ==="
#       aws ec2 get-console-output \
#         --instance-id ${aws_instance.zpa_connector[count.index].id} \
#         --region ${var.aws_region} \
#         --output text | grep -i "enrollment\|code\|oidc\|token" \
#         --profile ereyes-aws-lab
#     EOT
#   }
# }
