resource "aws_iam_openid_connect_provider" "github" {
    url = var.provider_url
    client_id_list = var.client_id_list
    thumbprint_list = var.thumbprint_list

    var = var.tags
}


data "aws_iam_policy_document" "assume_role" {
    statement {
        effect = "Allow"


        principals {
            type = "Federated"
            identifiers = [aws_iam_openid_connect_provider.github.arn]
        }

        actions = ["sts:AssumeRoleWithWebIdentity"]

        condition {
            test = "StringLike"
            variable = "token.actions.githubusercontent.com:sub"

            values  = [
                for repo in var.repositories : "repo:${repo}:*"
            ]
        }
    }
}

resource "aws_iam" "github_actions" {
    name = var.role_name
    assume_role_policy = data.aws_iam_policy_document.assume_role.json

    tags = var.tags 
}

resource "aws_iam_role_policy_attachment" "mnanaged" {
    for_each = toset(var.managed_policy_arns)

    role = aws_iam_role.github_actions.name
    policy_arn = each.value 
}