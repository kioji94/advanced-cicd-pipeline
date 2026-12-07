terraform {
  required_version = ">= 1.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Optional: store state in S3 for team use. Create the bucket and table
  # first, then uncomment and run `terraform init`.
  # backend "s3" {
  #   bucket         = "my-terraform-state-bucket"
  #   key            = "advanced-cicd-pipeline/terraform.tfstate"
  #   region         = "us-east-1"
  #   dynamodb_table = "terraform-state-lock"
  #   encrypt        = true
  # }
}
