terraform {
  backend "s3" {
bucket         = "nalband-terraform-state-bucket"           # Replace with your actual S3 bucket name
    key            = "terraform.tfstate"                    # The file path to store the state
    region         = "us-west-1"                            # Your AWS region
    encrypt        = true                                   # Encrypt state file at rest
    dynamodb_table = "terraform-state-lock-nalband"         # DynamoDB table for state locking
  }
}

provider "aws" {
    region = "us-west-1"
}