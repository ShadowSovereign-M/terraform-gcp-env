output "secret_id" {
  description = "The ID of the created secret"
  value       = google_secret_manager_secret.secret.secret_id
}

output "secret_version_id" {
  description = "The ID of the created secret version"
  value       = google_secret_manager_secret_version.secret_version.id
}
