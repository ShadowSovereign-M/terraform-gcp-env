############################
# Enable Required APIs
############################
resource "google_project_service" "required" {
  for_each = toset([
    "compute.googleapis.com",
    "run.googleapis.com",
    "pubsub.googleapis.com",
    "secretmanager.googleapis.com"
  ])

  service            = each.value
  disable_on_destroy = false
}

############################
# Common Labels
############################
locals {
  common_labels = {
    env     = "dev"
    managed = "terraform"
  }
}

############################
# Pub/Sub Module
############################
module "pubsub" {
  source = "./modules/pubsub"

  count = length(var.pubsub_topics) > 0 ? 1 : 0

  project_id = var.project_id
  topics     = var.pubsub_topics
  labels     = local.common_labels

  depends_on = [google_project_service.required]
}

############################
# Secret Manager Module
############################
module "secret_manager" {
  source = "./modules/secret_manager"

  for_each = var.secrets

  project_id  = var.project_id
  secret_id   = each.key
  secret_data = each.value
  labels      = local.common_labels

  depends_on = [google_project_service.required]
}

############################
# Compute Engine VM Module
############################
module "compute_instance" {
  source = "./modules/compute_instance"

  project_id   = var.project_id
  name         = var.vm_config.name
  machine_type = var.vm_config.machine_type
  zone         = var.vm_config.zone
  image        = var.vm_config.image
  labels       = local.common_labels

  depends_on = [google_project_service.required]
}

############################
# Cloud Run Module
############################
module "cloud_run" {
  source = "./modules/cloud_run"

  for_each = var.cloud_run_services

  project_id   = var.project_id
  region       = var.region
  service_name = each.key
  image        = each.value.image
  cpu          = each.value.cpu
  memory       = each.value.memory
  labels       = local.common_labels

  depends_on = [google_project_service.required]
}