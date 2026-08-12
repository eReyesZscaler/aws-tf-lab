# Generate a 4096-bit RSA private key locally
resource "tls_private_key" "main" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

# Register the public key with AWS as a named Key Pair
resource "aws_key_pair" "main" {
  key_name   = "${local.name_prefix}-keypair"
  public_key = tls_private_key.main.public_key_openssh

  tags = { Name = "${local.name_prefix}-keypair" }
}

# Save the private key locally as a .pem file
resource "local_file" "private_key" {
  content         = tls_private_key.main.private_key_pem
  filename        = "${path.module}/${var.key_pair_name}.pem"
  file_permission = "0600" # Owner read/write only — required for SSH
}
