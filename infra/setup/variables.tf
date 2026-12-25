variable "tf_state_bucket" {
  description = "Name of S3 bucket in AWS for state"
  default     = "siran-devops-recipe-app-api-tf-state"
}

variable "tf_state_lock_table" {
  description = "Name of the dynamodb table for tf state lock"
  default     = "siran-devops-recipe-app-api-tf-lock"
}

variable "project" {
  description = "Proejct name for tagging resources"
  default     = "recipe-app-api"
}

variable "contact" {
  description = "Contact name for tagging resource"
  default     = "ksiranjeevi92@outlook.com"
}
