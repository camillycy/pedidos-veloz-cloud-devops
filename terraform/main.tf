resource "aws_eks_cluster" "pedidos_veloz" {
  name     = var.cluster_name
  role_arn = "arn:aws:iam::123456789012:role/eks-cluster-role"

  vpc_config {
    subnet_ids = [
      "subnet-12345678",
      "subnet-87654321"
    ]
  }

  tags = {
    Name        = "Pedidos-Veloz"
    Environment = "Development"
    Project     = "Cloud-DevOps"
  }
}

