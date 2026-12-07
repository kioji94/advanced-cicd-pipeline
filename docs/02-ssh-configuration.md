# Step 2: SSH configuration

Ansible and Jenkins both reach the servers over SSH using the AWS key pair.

## Create the key pair (before step 1)
```bash
aws ec2 create-key-pair --key-name my-devops-key --query 'KeyMaterial' --output text > ~/.ssh/my-devops-key.pem
chmod 400 ~/.ssh/my-devops-key.pem
```
Put the same name in `key_name` in `terraform.tfvars`. Never commit the `.pem` file (it is in `.gitignore`).

## Test the connection
```bash
ssh -i ~/.ssh/my-devops-key.pem ubuntu@<jenkins_master_public_ip>
ssh -i ~/.ssh/my-devops-key.pem ubuntu@<jenkins_agent_public_ip>
```

## Convenient config
Add to `~/.ssh/config`:
```
Host jenkins-master
  HostName <jenkins_master_public_ip>
  User ubuntu
  IdentityFile ~/.ssh/my-devops-key.pem

Host jenkins-agent
  HostName <jenkins_agent_public_ip>
  User ubuntu
  IdentityFile ~/.ssh/my-devops-key.pem
```

## Master to agent key
Jenkins connects to the agent as the `jenkins` user. On the master, create a dedicated key as the jenkins user and authorize it on the agent:
```bash
sudo -u jenkins ssh-keygen -t ed25519 -f /var/lib/jenkins/.ssh/agent_key -N "" -C jenkins-master
sudo cat /var/lib/jenkins/.ssh/agent_key.pub
```
On the agent (after step 3 created the `jenkins` user):
```bash
sudo mkdir -p /home/jenkins/.ssh
echo "<public key>" | sudo tee -a /home/jenkins/.ssh/authorized_keys
sudo chown -R jenkins:jenkins /home/jenkins/.ssh && sudo chmod 700 /home/jenkins/.ssh && sudo chmod 600 /home/jenkins/.ssh/authorized_keys
```
If `/var/lib/jenkins/.ssh` does not exist yet: `sudo -u jenkins mkdir -p /var/lib/jenkins/.ssh`.

## Troubleshooting
- `Permission denied (publickey)`: wrong key or user (`ubuntu` on Ubuntu AMIs).
- `UNPROTECTED PRIVATE KEY FILE`: run `chmod 400` on the key.
- Timeout: your IP changed. Update `ssh_allowed_cidr` and re-apply Terraform.
