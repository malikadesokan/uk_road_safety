# ============================================================================
# This Terraform configuration provisions the BigQuery datasets and initial tables required for the UK Road Safety Data Platform. 
# It establishes the data warehouse structure using a layered data architecture, providing separate environments for raw data ingestion,
# data staging, intermediate transformations and analytical reporting.
# ============================================================================

# ===============================================
#   Create Datasets (Schemas)
# ===============================================

# ============================================================================
# landing_layer: Stores source datasets as they are ingested into BigQuery, before transformation.
# ============================================================================

resource "google_bigquery_dataset" "landing_layer" {
  dataset_id                  = "landing_layer"
  friendly_name               = "landing"
  description                 = "This dataset is the landing layer for the pipeline"
  location                    = "europe-west2"
  delete_contents_on_destroy =  true
  
}

# ============================================================================
# staging_layer: Provides the staging environment for initial data cleaning, standardisation and validation.
# ============================================================================

resource "google_bigquery_dataset" "bronze_layer" {
  dataset_id                  = "staging_layer"
  friendly_name               = "staging"
  description                 = "This dataset is the staging layer for the pipeline"
  location                    = "europe-west2"
  delete_contents_on_destroy =  true
  
}

# ============================================================================
# intermediate_layer: Holds transformed and integrated datasets used to support further modelling.
# ============================================================================

resource "google_bigquery_dataset" "silver_layer" {
  dataset_id                  = "intermediate_layer"
  friendly_name               = "intermediate"
  description                 = "This dataset is the intermediate layer for the pipeline"
  location                    = "europe-west2"
  
}

# ============================================================================
# mart_layer: Contains curated, business-ready datasets designed for reporting, analysis and visualisation.
# ============================================================================

resource "google_bigquery_dataset" "gold_layer" {
  dataset_id                  = "mart_layer"
  friendly_name               = "mart"
  description                 = "This dataset is the mart layer for the pipeline"
  location                    = "europe-west2"
  
}

# ===============================================
#  Create Tables in landing_layer
# ===============================================

# ===============================================
#  collision_data: Stores road traffic collision records.
# ===============================================

 resource "google_bigquery_table" "collision_table" {
  dataset_id = google_bigquery_dataset.landing_layer.dataset_id
  table_id   = "collision_data"
 
  deletion_protection = false

}

# ===============================================
#  casualties_data: Stores information about casualties involved in road traffic collisions.
# ===============================================

 resource "google_bigquery_table" "casualties_table" {
  dataset_id = google_bigquery_dataset.landing_layer.dataset_id
  table_id   = "casualties_data"
 
  deletion_protection = false

}

# ===============================================
#  vehicle_data: Stores information about vehicles involved in road traffic collisions.
# ===============================================

 resource "google_bigquery_table" "vehicle_table" {
  dataset_id = google_bigquery_dataset.landing_layer.dataset_id
  table_id   = "vehicle_data"
 
  deletion_protection = false

}