#------------------------------------------------------------------------------
# ECR Repository
#------------------------------------------------------------------------------

resource "aws_ecr_repository" "openmetadata_repository" {
  name                 = "${module.workspace.organization}-repository-${var.prefix}-${module.workspace.environment}"
  image_tag_mutability = "MUTABLE"

  image_scanning_configuration {
    scan_on_push = false
  }
}

resource "null_resource" "build_ecs_extract" {
  depends_on = [aws_ecr_repository.openmetadata_repository]
  provisioner "local-exec" {
    command = "bash build.sh ${var.aws_region} ${aws_ecr_repository.openmetadata_repository.repository_url}"
  }
  triggers = {
    time = timestamp()
  }
}
