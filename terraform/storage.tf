# ====================================================
# This Terraform configuration provisions a Google Cloud Storage (GCS) bucket to serve as the 
# central object storage location for the UK Road Safety Data Platform.
# The bucket provides the storage infrastructure for incoming road safety datasets and supporting reference data
# before they are loaded into BigQuery for further processing and analysis.
# It also establishes an initial folder structure to organise data according to its purpose and use within the pipeline.
# ====================================================



resource "google_storage_bucket" "uk_road_safety" {
  name     = var.project_id
  location = "europe-west2"
  force_destroy = true
  
  # retention_policy {
  #   retention_period = 777600
  #   is_locked = false
  # }

   uniform_bucket_level_access = true
}

# create raw folder
resource "google_storage_bucket_object" "raw" {
  name = "raw/"
  content = " "
  bucket = google_storage_bucket.uk_road_safety.name

  # retention {
  #   mode = "Unlocked"
  #   retain_until_time = 2026-21-30T23:59:59Z
  # }
}

# create lookup folder
resource "google_storage_bucket_object" "lookup_tables" {
  name = "lookup_tables/"
  content = " "
  bucket = google_storage_bucket.uk_road_safety.name
}
