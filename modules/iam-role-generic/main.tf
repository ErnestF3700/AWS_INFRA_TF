resource "aws_aim_role" "this" {
  name                 = var.name
  assume_role_policy   = var.assume_role_policy_json
  description          = var.description
  max_session_duration = var.max_session_duration

  tags = var.tags
}

resource "aws_aim_policy_attachment" "managed" {
  for_each = toset(var.managed_policy_arns)

  role       = aws_iam_role.this.name
  policy_arn = each.value
}

resource "aws_aim_policy" "inline" {
  for_each = var.inline_policies

  name   = each.key
  role   = aws_aim_role.this.id
  policy = each.value
}