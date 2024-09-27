######################################################################################################################
# ECR / DOCKERFILE / PYTHON CODE
######################################################################################################################
# ECR REPOSITORY
resource "aws_ecr_repository" "ecr_repository" {
  name = "${module.workspace.organization}-${var.ecr_repository_name}-${module.workspace.environment}"
  
  image_scanning_configuration {
    scan_on_push = true
  }
}

resource "null_resource" "build_ecs" {
  provisioner "local-exec" {
    command = "bash build.sh ${module.workspace.environment} ${module.workspace.organization} ${var.ecr_repository_name} ${aws_ecr_repository.ecr_repository.repository_url} ${var.aws_region} ${var.docker_file_path}"
  }
  triggers = {
    time = timestamp()
  }
}