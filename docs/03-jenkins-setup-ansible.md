# Step 3: Jenkins setup with Ansible

## Inventory
```bash
cd ansible
cp inventory/hosts.ini.example inventory/hosts.ini
# replace MASTER_PUBLIC_IP, AGENT_PUBLIC_IP, AGENT_PRIVATE_IP with terraform output values
ansible all -m ping
```

## Install
```bash
ansible-playbook playbooks/jenkins-master.yml
ansible-playbook playbooks/jenkins-agent.yml
```

The master playbook installs Java 17, the Jenkins LTS apt repository and package, Docker, and kubectl, then prints the initial admin password. The agent playbook installs Java 17, Docker, git, kubectl, AWS CLI v2, Node.js 20, and creates the `jenkins` user with `/home/jenkins/agent` as the work directory.

## First login
1. Open `http://<jenkins_master_public_ip>:8080`.
2. Paste the initial admin password from the playbook output (or `sudo cat /var/lib/jenkins/secrets/initialAdminPassword`).
3. Install suggested plugins, create your admin user.
4. Install extra plugins (Manage Jenkins -> Plugins): **SonarQube Scanner**, **GitHub Integration**, **Docker Pipeline**, **SSH Build Agents**, **Pipeline: Stage View**.

## Validate before running
```bash
ansible-playbook playbooks/jenkins-master.yml --syntax-check
yamllint -c ../.yamllint.yml .
```

## Note
The master playbook does not install the AWS CLI because deploys run on the agent. Builds run on the agent only (step 4).
