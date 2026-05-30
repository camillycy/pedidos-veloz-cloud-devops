variable "aws_region" {
  description = "Região da AWS"
  type        = string
  default     = "us-east-1"
}

variable "cluster_name" {
  description = "Nome do cluster"
  type        = string
  default     = "pedidos-veloz-cluster"
}
