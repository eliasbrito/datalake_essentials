module "glue_raw_to_cleaned" {
  source           = "../../modules/glue_raw_to_cleaned"
  job_name         = "${var.name_raw_to_cleaned}"
  glue_version     = "${var.glue_version_raw_to_cleaned}"
  worker_type      = "${var.worker_type_raw_to_cleaned}"
  number_of_workers= "${var.number_of_workers_raw_to_cleaned}"
  script_location  = "${var.script_location_raw_to_cleaned}"
  arguments        = "${var.arguments_raw_to_cleaned}"
  language         = "${var.language_raw_to_cleaned}"
  bookmark         = "${var.bookmark_raw_to_cleaned}"
  role_arn         = "${var.role_arn_raw_to_cleaned}"
}

module "glue_cleaned_to_curated" {
  source           = "../../modules/glue_cleaned_to_curated"
  job_name         = "${var.name_cleaned_to_curated}"
  glue_version     = "${var.glue_version_cleaned_to_curated}"
  worker_type      = "${var.worker_type_cleaned_to_curated}"
  number_of_workers= "${var.number_of_workers_cleaned_to_curated}"
  script_location  = "${var.script_location_cleaned_to_curated}"
  arguments        = "${var.arguments_cleaned_to_curated}"
  language         = "${var.language_cleaned_to_curated}"
  bookmark         = "${var.bookmark_cleaned_to_curated}"
  role_arn         = "${var.role_arn_cleaned_to_curated}"
}
