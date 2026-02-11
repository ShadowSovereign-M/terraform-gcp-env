############################
# Enable Required APIs
############################
resource "google_project_service" "required" {
  for_each = toset(var.gcp_service_list)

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

  for_each = toset(var.secrets)

  project_id  = var.project_id
  secret_id   = each.key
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
  allow_public_access = each.value.allow_public_access
  labels       = local.common_labels

  depends_on = [google_project_service.required]
}

############################
# Cloud SQL Module
############################
module "cloud_sql" {
  source = "./modules/cloud_sql"

  for_each = var.db_configs

  project_id       = var.project_id
  region           = var.region
  instance_name    = each.key
  database_version = each.value.database_version
  tier             = each.value.tier
  db_name          = each.value.db_name
  labels           = local.common_labels

  depends_on = [google_project_service.required]
}