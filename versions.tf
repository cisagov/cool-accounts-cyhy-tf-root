terraform {
  # If you use any other providers you should also pin them to the
  # major version currently being used.  This practice will help us
  # avoid unwelcome surprises.
  required_providers {
    # We have verified that our code works with version 6.75 of this
    # Terraform provider.
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.7"
    }
  }

  # We require at least version 1.5 of Terraform, matching the floor
  # used by the other COOL root modules.
  required_version = "~> 1.5"
}
