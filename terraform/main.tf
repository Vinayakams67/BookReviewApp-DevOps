provider "aws" {
  region = "us-east-1"
}

module "eks" {
  source          = "terraform-aws-modules/eks/aws"
  cluster_name    = "bookreview-cluster"
  cluster_version = "1.27"
  subnets         = ["subnet-xyz"]
  vpc_id          = "vpc-xyz"
}