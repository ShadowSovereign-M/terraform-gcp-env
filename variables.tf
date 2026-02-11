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
    image               = string
    cpu                 = optional(string, "1")
    memory              = optional(string, "512Mi")
    allow_public_access = optional(bool, false)
  }))
  default = {}
}

variable "secrets" {
  description = "List of secrets to create"
  type        = list(string)
  default     = []
}

variable "db_configs" {
  description = "Map of Cloud SQL database configurations"
  type = map(object({
    database_version = optional(string, "POSTGRES_15")
    tier            = optional(string, "db-f1-micro")
    db_name         = string
  }))
  default = {}
}

variable "gcp_service_list" {
  description = "List of GCP services to enable"
  type        = list(string)
  default = [
    "compute.googleapis.com",
    "run.googleapis.com",
    "pubsub.googleapis.com",
    "secretmanager.googleapis.com"
  ]
}