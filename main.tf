resource "google_storage_bucket" "my-bucket" {
  name                     = "terraform-demo-516315-data-7q2m9x"
  location                 = "europe-west3"
  force_destroy            = false
  public_access_prevention = "enforced"
}
provider "google" {
  project = "terraform-demo-516315"
  region  = "europe-west3"
}