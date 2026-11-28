# ========================================================
# This Terraform configuration enables the Google Cloud APIs required by the UK Road Safety Data Platform 
# and retrieves information about the currently configured Google Cloud project.
# Enabling the necessary APIs ensures that Terraform and other services can interact with the relevant Google Cloud resources
# during infrastructure provisioning and subsequent pipeline operations.
# ========================================================

# enable cloud api
resource "google_project_service" "apis" {
  for_each = toset([
    "storage.googleapis.com",
    "bigquery.googleapis.com"
  ])

    service = each.value

  disable_on_destroy = false
}

# Current project information to pull numeric project ID

data "google_project" "project" {}

