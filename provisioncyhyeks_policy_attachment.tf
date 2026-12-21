# ------------------------------------------------------------------------------
# Attach to the ProvisionAccount role the IAM policy that allows provisioning of
# the resources required by cisagov/cyhy-eks-tf-root.
# ------------------------------------------------------------------------------

resource "aws_iam_role_policy_attachment" "provisioncyhyeks_policy_attachment" {
  policy_arn = aws_iam_policy.provisioncyhyeks_policy.arn
  role       = var.provisionaccount_role_name
}
