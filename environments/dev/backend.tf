terraform {
  backend "s3" {
    bucket       = "terraform-tfstate-bucket-2505"
    key          = "dev/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
    encrypt      = true
  }
}

