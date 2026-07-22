resource "aws_instance" "ec2" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  key_name               = var.key_name

  subnet_id = "subnet-0027cf18ca1c0ac9d"

  associate_public_ip_address = true

  tags = {
    Name        = var.instance_name
    Environment = "Dev"
    Owner       = "Terraform"
  }
}