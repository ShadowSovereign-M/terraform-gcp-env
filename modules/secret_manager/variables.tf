variable "project_id" {
  description = "The project ID to deploy to"
  type        = string
}

variable "secret_id" {
  description = "The ID of the secret"
  type        = string
}


variable "labels" {
  description = "Labels to apply to the secret"
  type        = map(string)
  default     = {}
}
