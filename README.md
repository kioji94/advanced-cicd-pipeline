# Advanced CI/CD Pipeline - DevOps Practice Project

A complete, end-to-end CI/CD pipeline built with the major DevOps tools: **Terraform, Ansible, Jenkins, SonarQube, JFrog Artifactory, Docker, Amazon EKS, Prometheus, and Grafana**.

The pipeline provisions cloud infrastructure, configures Jenkins with code, builds and scans a demo application, publishes a Docker image to JFrog Artifactory, deploys it to Kubernetes (EKS), and monitors everything with Prometheus and Grafana.

## Architecture

```mermaid
flowchart LR
    Dev[Developer] -->|git push| GH[GitHub / GitLab]
    GH -->|webhook| J[Jenkins Master]
    J --> JA[Jenkins Agent]
    JA --> SQ[SonarQube: code analysis]
    JA --> DK[Docker: image build]
    DK --> JF[JFrog Artifactory: image registry]
    JA -->|kubectl apply| EKS[(Amazon EKS)]
    JF -->|image pull| EKS
    EKS --> P[Prometheus]
    P --> G[Grafana]
    TF[Terraform] -->|provisions| AWS[VPC, EKS, EC2]
    AN[Ansible] -->|configures| J
    AN -->|configures| JA
```

## The 12 steps

| # | Step | Tools | Docs |
|---|------|-------|------|
| 1 | Infrastructure provisioning | Terraform | [docs/01-infrastructure-terraform.md](docs/01-infrastructure-terraform.md) |
| 2 | SSH configuration | SSH, AWS key pairs | [docs/02-ssh-configuration.md](docs/02-ssh-configuration.md) |
| 3 | Jenkins setup | Ansible | [docs/03-jenkins-setup-ansible.md](docs/03-jenkins-setup-ansible.md) |
| 4 | Jenkins master-agent integration | Jenkins, SSH | [docs/04-jenkins-master-agent.md](docs/04-jenkins-master-agent.md) |
| 5 | GitHub integration | Jenkins, GitHub | [docs/05-github-integration.md](docs/05-github-integration.md) |
| 6 | Webhook trigger setup | GitHub webhooks | [docs/06-webhook-trigger.md](docs/06-webhook-trigger.md) |
| 7 | SonarQube integration | SonarQube | [docs/07-sonarqube.md](docs/07-sonarqube.md) |
| 8 | JFrog Artifactory integration | JFrog | [docs/08-jfrog-artifactory.md](docs/08-jfrog-artifactory.md) |
| 9 | Docker image build & push to JFrog | Docker, JFrog | [docs/09-docker-build-push.md](docs/09-docker-build-push.md) |
| 10 | Kubernetes cluster setup | Terraform, EKS | [docs/10-eks-cluster-setup.md](docs/10-eks-cluster-setup.md) |
| 11 | Kubernetes deployment | kubectl, Kubernetes | [docs/11-kubernetes-deployment.md](docs/11-kubernetes-deployment.md) |
| 12 | Monitoring | Prometheus, Grafana | [docs/12-monitoring.md](docs/12-monitoring.md) |

## Repository layout

```
advanced-cicd-pipeline/
├── terraform/            # Step 1 + 10: VPC, EKS cluster, Jenkins EC2 instances
│   ├── versions.tf       # Provider and Terraform version constraints
│   ├── main.tf           # Locals and data sources
│   ├── variables.tf      # All input variables
│   ├── vpc.tf            # VPC, subnets, routing, NAT
│   ├── security-groups.tf
│   ├── eks.tf            # EKS cluster + node group + access entries
│   ├── jenkins.tf        # Jenkins master + agent EC2 instances and IAM
│   ├── outputs.tf        # IPs, cluster name, kubeconfig command
│   └── terraform.tfvars.example
├── ansible/              # Step 3: Jenkins installation with Ansible
│   ├── ansible.cfg
│   ├── inventory/hosts.ini.example
│   └── playbooks/
│       ├── jenkins-master.yml   # Java 17 + Jenkins LTS + Docker
│       └── jenkins-agent.yml    # Java 17 + Docker + agent user
├── jenkins/
│   └── Jenkinsfile       # The whole pipeline as code (steps 5-11)
├── app/                  # Demo application (Node.js, no dependencies)
│   ├── server.js
│   ├── app.test.js
│   ├── package.json
│   ├── Dockerfile
│   └── sonar-project.properties
├── kubernetes/           # Step 11: deployment manifests
│   ├── namespace.yaml
│   ├── deployment.yaml
│   └── service.yaml
├── monitoring/           # Step 12: Prometheus + Grafana via Helm
│   └── prometheus-values.yaml
├── docs/                 # Step-by-step guides for all 12 steps
├── .github/workflows/validate.yml   # GitHub Actions: lint + validate
├── .gitlab-ci.yml        # GitLab CI: same checks
└── README.md
```

## Prerequisites

- An AWS account with permissions for VPC, EC2, EKS, and IAM
- Terraform >= 1.5
- Ansible >= 2.15 (on your local machine or a control node)
- An SSH key pair created in AWS (step 2)
- A GitHub account (and optionally GitLab) for hosting
- A SonarQube server and a JFrog Artifactory instance (steps 7-8 cover free options)

## Quick start

1. Clone this repo and fill in `terraform/terraform.tfvars` from the example.
2. Run Terraform to provision the VPC, EKS cluster, and Jenkins servers (step 1).
3. Configure SSH access to the new EC2 instances (step 2).
4. Run the Ansible playbooks to install Jenkins master and agent (step 3).
5. Follow steps 4-12 in `docs/` to wire up the pipeline end to end.

## CI on both hosts

This repo carries the same validation pipeline for both hosts:

- **GitHub Actions**: `.github/workflows/validate.yml`
- **GitLab CI**: `.gitlab-ci.yml`

Both run the same checks: Terraform format and validation, YAML lint, Hadolint on the Dockerfile, and the app's unit tests.

