terraform {
  backend "s3" {
    bucket         = "statefiles-dev-423407674537"
    key            = "terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
  }
}
