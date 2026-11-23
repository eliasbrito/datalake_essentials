terraform {
  backend "local" {
    path          = "tfstate/terraform.tfstate"
    workspace_dir = "backend_terraform"
  }
}