terraform {
  backend "s3" {
    bucket       = "eksdemo-terraform-state"
    key          = "eksdemo/prod/terraform.tfstate"
    region       = "us-west-2"
    use_lockfile = true # native S3 state locking (shared with the whole team; no DynamoDB)
    encrypt      = true
  }
}
