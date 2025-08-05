provider "aws" {
  region = "ap-south-1"
}

resource "aws_key_pair" "deployer" {
  key_name   = "deployer-key"
  public_key = file("~/.ssh/id_rsa.pub")  # Adjust this path as needed
}

resource "aws_instance" "web" {
  ami                    = "ami-0c2b8ca1dad447f8a" # Amazon Linux 2 AMI in us-east-1
  instance_type          = "t2.micro"
  key_name               = aws_key_pair.deployer.key_name
  associate_public_ip_address = true

  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              amazon-linux-extras install docker -y
              service docker start
              usermod -a -G docker ec2-user
              docker run -d -p 5000:5000 <your_flask_image>
              docker run -d -p 3000:3000 <your_express_image>
              EOF

  tags = {
    Name = "flask-express-instance"
  }
}

output "public_ip" {
  value = aws_instance.web.public_ip
}
