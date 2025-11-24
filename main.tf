resource "aws_instance" "go_fafa_ec2" {
  ami           = "ami-0c2b8ca1dad447f8a" # Ubuntu 22.04 LTS
  instance_type = "t2.micro"
  key_name      = "Meg" # <-- CHANGE THIS to your key pair name

  vpc_security_group_ids = [aws_security_group.ec2_sg.id]
  subnet_id = aws_subnet.public_subnet.id
  tags = {
    Name = "go-fafa-app"
  }

  user_data = <<-EOF
              #!/bin/bash
              apt update -y

              # Install Docker
              apt install -y docker.io
              systemctl enable docker
              systemctl start docker
              usermod -aG docker ubuntu

              # Install Docker Compose v2
              curl -L "https://github.com/docker/compose/releases/download/2.28.1/docker-compose-$(uname -s)-$(uname -m)" \
                -o /usr/local/bin/docker-compose
              chmod +x /usr/local/bin/docker-compose
              
              # Install Nginx
              apt install -y nginx
              systemctl enable nginx
              systemctl start nginx
              EOF
}
