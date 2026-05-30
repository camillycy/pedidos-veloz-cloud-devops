output "cluster_name" {
  value = aws_eks_cluster.pedidos_veloz.name
}

output "cluster_endpoint" {
  value = aws_eks_cluster.pedidos_veloz.endpoint
}

