terraform {
  # If you use any other providers you should also pin them to the
  # major version currently being used.  This practice will help us
  # avoid unwelcome surprises.
  required_providers {
    # The modules used by this root module are referenced by their
    # current HEADs, and cisagov/disable-inactive-iam-users-tf-module
    # now requires at least version 6.21 of the Terraform AWS provider.
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.21"
    }
  }

  # Version 1.1 of Terraform is the first version to support the
  # nullable key in variable definitions.
  required_version = "~> 1.1"
}
