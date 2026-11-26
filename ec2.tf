resource "aws_instance" "monitoring_instance" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = "t2.micro"

  subnet_id = sort(data.aws_subnets.default.ids)[0]

  associate_public_ip_address = true

  user_data                   = file("${path.module}/user-data.sh")
  user_data_replace_on_change = true

  # Enables one-minute EC2 metrics in CloudWatch
  monitoring = true

  metadata_options {
    http_tokens = "required"
  }

  tags = {
    Name    = "sahil-cloudwatch-monitoring"
    Project = "capstone-P3"
    Owner   = "Sahil-Dogra"
  }
}