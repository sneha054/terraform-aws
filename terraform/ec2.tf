resource "aws_instance" "app_instance" {
  ami           = "ami-0c94855ba95c71c99" # Amazon Linux 2 AMI (Update if needed)
  instance_type = var.instance_type

  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              yum install -y docker git
              service docker start
              usermod -a -G docker ec2-user

              # Authenticate to ECR
              aws ecr get-login-password --region ${var.aws_region} | docker login --username AWS --password-stdin ${aws_ecr_repository.flask_repo.repository_url}
              aws ecr get-login-password --region ${var.aws_region} | docker login --username AWS --password-stdin ${aws_ecr_repository.express_repo.repository_url}

              # Pull images and run containers
              docker run -d -p 5000:5000 ${aws_ecr_repository.flask_repo.repository_url}:latest
              docker run -d -p 3000:3000 ${aws_ecr_repository.express_repo.repository_url}:latest
              EOF

  tags = {
    Name = "${var.project_name}-instance"
  }
}
