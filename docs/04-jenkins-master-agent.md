# Step 4: Jenkins master-agent integration

Keep builds off the master: the master schedules, the agent builds.

## Add the agent
1. Manage Jenkins -> Nodes -> New Node. Name `docker-agent`, type Permanent Agent.
2. Settings:
   - Remote root directory: `/home/jenkins/agent`
   - Labels: `docker-agent` (the Jenkinsfile uses this label)
   - Usage: Only build jobs with label expressions matching this node
   - Launch method: Launch agents via SSH
   - Host: `<jenkins_agent_private_ip>` (both servers share the VPC)
3. Credentials -> Add -> SSH Username with private key. Username `jenkins`, private key: contents of `/var/lib/jenkins/.ssh/agent_key` from step 2.
4. Host key verification: Non verifying (practice setup) or Known hosts file.
5. Save. The node should turn online within a minute.

## Keep the master free
Manage Jenkins -> Nodes -> Built-In Node -> Configure -> set executors to `0`.

## Verify
Run a test job with `agent { label 'docker-agent' }` that executes `docker --version && node --version && kubectl version --client`.

## Troubleshooting
- Node offline, "Connection refused": the agent is not reachable on 22 from the master. The agent security group allows SSH from your IP and from inside the VPC CIDR (so the master can reach the private IP).
- `Java not found`: rerun `jenkins-agent.yml`.
