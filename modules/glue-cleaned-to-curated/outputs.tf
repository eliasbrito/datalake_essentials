output "job_raw_to_cleaned" {
  value = "${join(",", aws_glue_job.glue_job.*.id)}"
}
