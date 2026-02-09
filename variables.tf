variable "project_id" {
  description = "The project ID to deploy to"
  type        = string
}

variable "region" {
  description = "The region to deploy to"
  type        = string
  default     = "asia-south1"
}

variable "pubsub_topics" {
  description = "List of Pub/Sub topics to create"
  type        = list(string)
  default     = []
}

variable "vm_config" {
  description = "Configuration for the Compute instance"
  type = object({
    name         = string
    machine_type = string
    zone         = string
    image        = string
  })
}

variable "cloud_run_services" {
  description = "Map of Cloud Run services to deploy"
  type = map(object({
    image  = string
    cpu    = optional(string, "1")
    memory = optional(string, "512Mi")
  }))
  default = {}
}

variable "secrets" {
  description = "Map of secrets to create"
  type        = map(string)
  default     = {}
}