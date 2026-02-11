# Terraform GCP Environment: Free Tier Optimized

This project provides a fully automated, dynamic, and cost-optimized infrastructure on Google Cloud Platform, designed to fit largely within the GCP Free Tier.

## 🏗️ Architecture Overview

The project uses a **Modular Design** where resources are separated into specialized components. It is driven by a **Dynamic Root Configuration**, meaning you can scale resources just by editing `terraform.tfvars`.

```mermaid
graph TD
    subgraph "GCP Project"
        API["Required APIs (Dynamic)"] --> VPC["Default VPC"]
        VPC --> VM["Compute Engine (e2-micro)"]
        VPC --> DB["Cloud SQL (db-f1-micro)"]
        API --> CR["Cloud Run (Unthrottled)"]
        API --> PS["Pub/Sub Topics"]
        API --> SM["Secret Manager"]
    end

    TF["terraform.tfvars"] -- "Configures" --> Main["main.tf (Root)"]
    Main -- "Calls" --> ModVM["Module: Compute"]
    Main -- "Calls" --> ModSQL["Module: Cloud SQL"]
    Main -- "Calls" --> ModCR["Module: Cloud Run"]
    Main -- "Calls" --> ModPS["Module: Pub/Sub"]
    Main -- "Calls" --> ModSM["Module: Secret Manager"]
```

## 🚀 Resources Created

Running `terraform apply` has provisioned the following:

| Component | Resource Details | Tier/Size | Free Tier Note |
| :--- | :--- | :--- | :--- |
| **Compute Engine** | `free-vm` (Debian 11) | `e2-micro` | **Free** (in us-central1) |
| **Cloud SQL** | `free-db-instance` (PostgreSQL) | `db-f1-micro` | Low Cost (~$9/mo) |
| **Cloud Run** | `free-cloudrun` (Hello image) | 512Mi / 1 CPU | **Free** (first 2M req/mo) |
| **Pub/Sub** | `topic-a`, `topic-b` | N/A | **Free** (first 10GB/mo) |
| **Secret Manager** | `secret-x`, `secret-y` | N/A | Low Cost ($0.03/secret) |

## 🛠️ Project Structure

- `main.tf`: The project orchestrator. Manages API enablement and calls all sub-modules.
- `variables.tf`: Defines the input schema. Uses `optional` types for flexibility.
- `terraform.tfvars`: **Your Control Panel**. All custom values go here.
- `modules/`:
    - `compute_instance`: Handles VM creation and networking.
    - `cloud_sql`: Manages database instances and internal DBs.
    - `cloud_run`: Deploys containerized services.
    - `pubsub`: Creates dynamic sets of messaging topics.
    - `secret_manager`: Sets up secret containers.

## ⚙️ How to Customize

### Adding Services
The `gcp_service_list` ensures you never get "API not enabled" errors. To enable a new service (e.g., Cloud Vision), just add it to the list:
```hcl
gcp_service_list = [..., "vision.googleapis.com"]
```

### Scaling Resources
To add a third Pub/Sub topic or another secret, simply add it to the corresponding list:
```hcl
pubsub_topics = ["topic-a", "topic-b", "topic-new"]
secrets       = ["secret-x", "secret-y", "secret-z"]
```

### Modifying the Database
The `db_configs` map allows you to spin up multiple databases or change the engine version:
```hcl
db_configs = {
  "instance-1" = { database_version = "POSTGRES_15", ... }
}
```

## 🔒 Security Notes
- **IAM**: Cloud Run public access is disabled by default to prevent permission errors and unauthorized access.
- **Secrets**: Names are created via Terraform, but values should be managed via the GCP Console or CLI for maximum security.
- **Deletion Protection**: Disabled for the SQL instance to allow easy cleanup, but should be enabled (`true`) for production workloads.
