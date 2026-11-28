
# Generate BI user and dataset combinations

locals {

  bi_dataset_access = {
    for pair in setproduct(
      local.bi_developers,
      local.analytics_datasets
    ) :

    "${pair[0]}-${pair[1]}" => {
      email      = pair[0]
      dataset_id = pair[1]
    }
  }

}
