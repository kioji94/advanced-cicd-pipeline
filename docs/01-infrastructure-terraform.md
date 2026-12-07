# Step 1: Infrastructure provisioning (Terraform)

Terraform creates everything in AWS: a VPC with 2 public and 2 private subnets, an internet gateway, a NAT gateway, security groups, two Ubuntu 22.04 EC2 instances (Jenkins master and agent), and the EKS cluster with a managed node group.

## Before you start
- AWS CLI configured (`aws configure`) with a user that can create VPC, EC2, EKS and IAM resources.
- An EC2 key pair (see step 2).
- Terraform >= 1.5.

## Run it
```bash
cd terraform
cp terraform.tfvars.example terraform.tfvars   # edit key_name and your IP
terraform init
terraform fmt -check
terraform validate
terraform plan -out tfplan
terraform apply tfplan
terraform output
```

Keep the outputs. You need `jenkins_master_public_ip`, `jenkins_agent_public_ip` and `jenkins_agent_private_ip` in the next steps.

## Cost warning
The EKS control plane (about $0.10/hour), the NAT gateway and the EC2/worker instances all bill while they run. When you finish practicing:
```bash
terraform destroy
```
Delete the `demo-app` LoadBalancer service and the Grafana LoadBalancer first (`kubectl delete ns demo-app monitoring`), otherwise the AWS load balancers block VPC deletion.

## Files
| File | Purpose |
|------|---------|
| `versions.tf` | Terraform and AWS provider versions, optional S3 backend |
| `main.tf` | Provider, AMI lookup, locals |
| `vpc.tf` | Network |
| `security-groups.tf` | SSH and Jenkins UI limited to your IP |
| `jenkins.tf` | Jenkins master and agent plus IAM role |
| `eks.tf` | Cluster, node group, Jenkins access to the cluster |
