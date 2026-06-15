resource "tls_private_key" "rsa" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "generated_key" {
  key_name   = var.key_name
  public_key = tls_private_key.rsa.public_key_openssh
}

resource "local_file" "ssh_key_pem" {
  content  = tls_private_key.rsa.private_key_pem
  filename = "${var.key_name}.pem"
  file_permission = "0400"
}
