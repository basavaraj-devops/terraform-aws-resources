variable "region" {
  default     = "ap-south-1"
  description = "AWS region"
}

variable "cluster_name" {
  default     = "eks-wwl"
  description = "EKS cluster name"
}

variable "cluster_version" {
  default     = "1.31"
  description = "Kubernetes version"
}

variable "vpc_cidr" {
  default     = "10.0.0.0/16"
  description = "VPC CIDR block"
}

variable "environment" {
  default     = "production"
  description = "Deployment environment"
}

variable "instance_types" {
  default     = ["t3.medium"]
  description = "Worker node instance types"
}

variable "desired_size" {
  default     = 2
  description = "Desired number of worker nodes"
}

variable "max_size" {
  default     = 4
  description = "Maximum number of worker nodes"
}

variable "min_size" {
  default     = 1
  description = "Minimum number of worker nodes"
}

variable "eks_addons" {
  type = list(object({
    name    = string
    version = string
  }))
  default = [
    {
      name    = "vpc-cni"
      version = "v1.10.1-eksbuild.1"
    },
    {
      name    = "coredns"
      version = "v1.8.4-eksbuild.1"
    },
    {
      name    = "kube-proxy"
      version = "v1.21.2-eksbuild.2"
    },
    {
      name    = "aws-ebs-csi-driver"
      version = "v1.3.0-eksbuild.1"
    }
  ]
}