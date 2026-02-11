output "connection_name" {
  description = "The connection name of the instance"
  value       = google_sql_database_instance.instance.connection_name
}

output "public_ip_address" {
  description = "The public IP address of the instance"
  value       = google_sql_database_instance.instance.public_ip_address
}
