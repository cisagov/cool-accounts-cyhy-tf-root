# ------------------------------------------------------------------------------
# Create the IAM policy that allows all of the permissions necessary to
# provision the resources required by cisagov/cyhy-eks-tf-root.
# ------------------------------------------------------------------------------

# EC2 (VPC/subnet/etc.) permissions are deliberately absent: the
# ProvisionAccount role already carries them via
# provisioncyhyroot_policy.tf. IAM permissions are likewise covered by
# the IAMFullAccess policy that the provisionaccount module attaches.
data "aws_iam_policy_document" "provisioncyhyeks_policy_doc" {
  statement {
    actions = [
      "acm:AddTagsToCertificate",
      "acm:DeleteCertificate",
      "acm:DescribeCertificate",
      "acm:ListTagsForCertificate",
      "acm:RemoveTagsFromCertificate",
      "acm:RequestCertificate",
    ]

    resources = [
      "*",
    ]
  }

  statement {
    actions = [
      "ecr:CreateRepository",
      "ecr:DeleteLifecyclePolicy",
      "ecr:DeleteRepository",
      "ecr:DescribeRepositories",
      "ecr:GetLifecyclePolicy",
      "ecr:ListTagsForResource",
      "ecr:PutImageScanningConfiguration",
      "ecr:PutImageTagMutability",
      "ecr:PutLifecyclePolicy",
      "ecr:TagResource",
      "ecr:UntagResource",
    ]

    resources = [
      "*",
    ]
  }

  statement {
    actions = [
      "eks:AssociateAccessPolicy",
      "eks:CreateAccessEntry",
      "eks:CreateCluster",
      "eks:CreatePodIdentityAssociation",
      "eks:DeleteAccessEntry",
      "eks:DeleteCluster",
      "eks:DeletePodIdentityAssociation",
      "eks:DescribeAccessEntry",
      "eks:DescribeCluster",
      "eks:DescribePodIdentityAssociation",
      "eks:DescribeUpdate",
      "eks:DisassociateAccessPolicy",
      "eks:ListAccessEntries",
      "eks:ListAssociatedAccessPolicies",
      "eks:ListPodIdentityAssociations",
      "eks:ListTagsForResource",
      "eks:TagResource",
      "eks:UntagResource",
      "eks:UpdateClusterConfig",
      "eks:UpdateClusterVersion",
      "eks:UpdatePodIdentityAssociation",
    ]

    resources = [
      "*",
    ]
  }

  # Read-only: the root module only looks up the load balancer that the
  # in-cluster Ingress controller created, so that DNS records can point
  # at it.
  statement {
    actions = [
      "elasticloadbalancing:DescribeLoadBalancerAttributes",
      "elasticloadbalancing:DescribeLoadBalancers",
      "elasticloadbalancing:DescribeTags",
    ]

    resources = [
      "*",
    ]
  }

  statement {
    actions = [
      "wafv2:CreateWebACL",
      "wafv2:DeleteWebACL",
      "wafv2:GetWebACL",
      "wafv2:ListTagsForResource",
      "wafv2:TagResource",
      "wafv2:UntagResource",
      "wafv2:UpdateWebACL",
    ]

    resources = [
      "*",
    ]
  }

  statement {
    actions = [
      "kms:CreateAlias",
      "kms:CreateKey",
      "kms:DeleteAlias",
      "kms:DescribeKey",
      "kms:EnableKeyRotation",
      "kms:GetKeyPolicy",
      "kms:GetKeyRotationStatus",
      "kms:ListAliases",
      "kms:ListResourceTags",
      "kms:PutKeyPolicy",
      "kms:ScheduleKeyDeletion",
      "kms:TagResource",
      "kms:UntagResource",
      "kms:UpdateAlias",
    ]

    resources = [
      "*",
    ]
  }
}

resource "aws_iam_policy" "provisioncyhyeks_policy" {
  description = var.provisioncyhyeks_policy_description
  name        = var.provisioncyhyeks_policy_name
  policy      = data.aws_iam_policy_document.provisioncyhyeks_policy_doc.json
}
