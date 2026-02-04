resource "aws_eks_node_group" "little_gems_nodes" {
  cluster_name    = aws_eks_cluster.little_gems.name
  node_group_name = "${var.cluster_name}-nodegroup"
  node_role_arn  = aws_iam_role.node_role.arn
  subnet_ids     = var.subnet_ids

  instance_types = [var.node_instance_type]

  scaling_config {
    desired_size = 2
    max_size     = 3
    min_size     = 1
  }

  depends_on = [
    aws_iam_role_policy_attachment.node_policy_attachments
  ]
}
