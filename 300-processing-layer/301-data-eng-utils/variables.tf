#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------
variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "s3_prefix" {
  description = "Base prefix inside the support bucket where shared Python libraries are stored"
  type        = string
  default     = "shared-libs/data-eng-utils"
}

variable "lambda_compatible_runtimes" {
  description = "Python runtimes supported by the Lambda Layer (zoneinfo requires Python 3.9+)"
  type        = list(string)
  default     = ["python3.9", "python3.10", "python3.11", "python3.12"]
}

variable "lambda_compatible_architectures" {
  description = "Instruction set architectures supported by the Lambda Layer"
  type        = list(string)
  default     = ["x86_64", "arm64"]
}
