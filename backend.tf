terraform {
  backend "s3" {
    bucket = "umoh-bucket"
    key    = "terraform.tfstate"
    region = "us-east-1"
  }
}

