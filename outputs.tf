output "cloud_run_services" {
  description = "Details of the deployed Cloud Run services"
  value = {
    for k, v in module.cloud_run : k => {
      name = v.service_name
      uri  = v.service_uri
    }
  }
}

output "vm_public_ip" {
  description = "Public IP of the created VM"
  value       = module.compute_instance.public_ip
}

output "pubsub_topics" {
  description = "List of created Pub/Sub topics"
  value       = try(module.pubsub[0].topic_names, [])
}

output "secret_ids" {
  description = "IDs of the created secrets"
  value       = [for s in module.secret_manager : s.secret_id]
  sensitive   = true
}