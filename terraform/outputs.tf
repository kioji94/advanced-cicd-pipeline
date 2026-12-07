output "jenkins_master_public_ip" {
  description = "Public IP of the Jenkins master (open http://<ip>:8080)"
  value       = aws_instance.jenkins_master.public_ip
}

output "jenkins_agent_public_ip" {
  description = "Public IP of the Jenkins build agent"
  value       = aws_instance.jenkins_agent.public_ip
}

output "jenkins_agent_private_ip" {
  description = "Private IP of the Jenkins agent (use this when adding the node in Jenkins)"
  value       = aws_instance.jenkins_agent.private_ip
}

output "eks_cluster_name" {
  description = "Name of the EKS cluster"
  value       = aws_eks_cluster.main.name
}

output "eks_cluster_endpoint" {
  description = "API server endpoint of the EKS cluster"
  value       = aws_eks_cluster.main.endpoint
}

output "configure_kubectl" {
  description = "Command to configure kubectl for this cluster"
  value       = "aws eks update-kubeconfig --region ${var.region} --name ${aws_eks_cluster.main.name}"
}

output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.main.id
}
