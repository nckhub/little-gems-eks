resource "aws_iam_policy" "alb_controller_policy" {
  name        = "little-gems-dev-alb-controller-policy"
  description = "IAM policy for AWS Load Balancer Controller"
  policy      = file("${path.module}/alb_controller_policy.json")
}
