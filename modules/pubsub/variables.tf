variable "project_id" {
  description = "The project ID to deploy to"
  type        = string
}

variable "topics" {
  description = "List of Pub/Sub topics to create"
  type        = list(string)
}

variable "labels" {
  description = "Labels to apply to the Pub/Sub topics"
  type        = map(string)
  default     = {}
}
