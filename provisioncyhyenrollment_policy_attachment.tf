# ------------------------------------------------------------------------------
# Attach to the ProvisionAccount role the IAM policy that allows provisioning of
# the resources required by cisagov/cyhy-enrollment-tf-root.
# ------------------------------------------------------------------------------

resource "aws_iam_role_policy_attachment" "provisioncyhyenrollment_policy_attachment" {
  policy_arn = aws_iam_policy.provisioncyhyenrollment_policy.arn
  role       = var.provisionaccount_role_name
}
