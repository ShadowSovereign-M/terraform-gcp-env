output "topic_ids" {
  description = "The IDs of the created Pub/Sub topics"
  value       = [for topic in google_pubsub_topic.topics : topic.id]
}

output "topic_names" {
  description = "The names of the created Pub/Sub topics"
  value       = [for topic in google_pubsub_topic.topics : topic.name]
}
