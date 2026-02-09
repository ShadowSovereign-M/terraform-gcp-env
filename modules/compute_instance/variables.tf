variable "project_id" {
  description = "The project ID to deploy to"
  type        = string
}

variable "name" {
  description = "Name of the VM"
  type        = string
}

variable "machine_type" {
  description = "Machine type of the VM"
  type        = string
}

variable "zone" {
  description = "Zone to deploy the VM to"
  type        = string
}

variable "image" {
  description = "Image to use for the VM boot disk"
  type        = string
}

variable "labels" {
  description = "Labels to apply to the VM"
  type        = map(string)
  default     = {}
}
