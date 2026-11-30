resource "google_storage_bucket" "my-bucket" {
  name                     = "terraform-demo-516315-data-a8k4p2_bucket"
  location                 = "europe-west3"
  force_destroy            = false
  public_access_prevention = "enforced"
}
provider "google" {
  project = "terraform-demo-516315"
  region  = "europe-west3"
}