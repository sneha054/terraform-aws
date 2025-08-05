resource "aws_ecr_repository" "flask_repo" {
  name = "${var.project_name}-flask"
}

resource "aws_ecr_repository" "express_repo" {
  name = "${var.project_name}-express"
}
