output "cluster_name" {
  value = aws_eks_cluster.little_gems.name
}

output "cluster_endpoint" {
  value = aws_eks_cluster.little_gems.endpoint
}

output "cluster_ca_certificate" {
  value = aws_eks_cluster.little_gems.certificate_authority[0].data
}

output "oidc_provider_arn" {
  value = aws_iam_openid_connect_provider.eks_oidc_provider.arn
}

output "oidc_provider_url" {
  value = aws_iam_openid_connect_provider.eks_oidc_provider.url
}
