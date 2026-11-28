# Create Amazon ECR Registry

resource "aws_ecr_repository" "app" {
  name                 = "devops-app"
  image_tag_mutability = "IMMUTABLE"
  force_delete         = false

  image_scanning_configuration {
    scan_on_push = true
  }

  encryption_configuration {
    encryption_type = "AES256"
  }

  tags = {
    Name = "devops-app-ecr"
  }
}