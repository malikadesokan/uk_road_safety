# ==============================================
# Purpose
# This Terraform configuration defines the Google Cloud provider required for Terraform to interact with Google Cloud Platform (GCP).
# It specifies the Google provider source, pins the provider version and establishes the default Google Cloud project
# and region in which infrastructure resources will be managed.
# ==============================================

terraform {
  required_providers {
    google = {
      source = "hashicorp/google"
      version = "7.34.0"
    }
  }

}

provider "google" {
    # Configuration details
  project     = var.project_id
  region      = "europe-west2"
}