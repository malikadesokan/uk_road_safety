# =================================================
# This Terraform configuration manages Identity and Access Management (IAM) permissions within the Google Cloud project. 
# It defines role-based access for different project team members, ensuring that administrators, data engineers and BI developers
# have the appropriate permissions to perform their responsibilities.
# The configuration follows the principle of role-based access control (RBAC), separating infrastructure administration, 
# data engineering and business intelligence access.
# =================================================



# Grant admin Access
resource "google_project_iam_member" "project" {

  for_each = toset(local.admin)

  project = var.project_id
  role    = "roles/cloud.admin"
  member  = "user:${each.value}"

}

# Allow Admin to manage project IAM

resource "google_project_iam_member" "data_engineer_iam_admin" {

  for_each = toset(local.admin)

  project = var.project_id
  role    = "roles/resourcemanager.projectIamAdmin"
  member  = "user:${each.value}"

}

# # Give Data Engineers project Editor access

# resource "google_project_iam_member" "data_engineer_editor" {

#   for_each = toset(local.data_engineers)

#   project = var.project_id
#   role    = "roles/editor"
#   member  = "user:${each.value}"

# }

# Give Data Engineers full BigQuery access

resource "google_project_iam_member" "data_engineer_bigquery_admin" {

  for_each = toset(local.data_engineers)

  project = var.project_id
  role    = "roles/bigquery.admin"
  member  = "user:${each.value}"

}

# Give Data Engineers full GCS access

resource "google_project_iam_member" "data_engineer_storage_admin" {

  for_each = toset(local.data_engineers)

  project = var.project_id
  role    = "roles/storage.admin"
  member  = "user:${each.value}"

}


# Allow BI Developers to run BigQuery queries

resource "google_project_iam_member" "bi_developer_job_user" {

  for_each = toset(local.bi_developers)

  project = var.project_id
  role    = "roles/bigquery.jobUser"
  member  = "user:${each.value}"

}


# Grant BI Developers read-only dataset access

resource "google_bigquery_dataset_iam_member" "bi_developer_dataset_viewer" {

  for_each = local.bi_dataset_access

  project    = var.project_id
  dataset_id = each.value.dataset_id

  role   = "roles/bigquery.dataViewer"
  member = "user:${each.value.email}"

  depends_on = [ 
    google_bigquery_dataset.mart_layer
   ]

}