# Step 7: SonarQube integration

## Run SonarQube
For practice, run it in Docker on the agent or a separate small host (needs about 2 GB RAM):
```bash
docker run -d --name sonarqube -p 9000:9000 sonarqube:lts-community
```
Open port 9000 to the Jenkins master/agent. Login `admin` / `admin`, change the password. Alternatively use SonarCloud.

## Token and project
1. SonarQube -> My Account -> Security -> generate a token.
2. Create project with key `advanced-cicd-demo-app` (matches `app/sonar-project.properties`).

## Jenkins
1. Credentials: Secret text with the token, ID `sonarqube-token`.
2. Manage Jenkins -> System -> SonarQube servers: name `sonarqube`, URL `http://<sonar-host>:9000`, token credential.
3. Manage Jenkins -> Tools -> SonarQube Scanner: name `sonar-scanner`, install automatically.
4. In SonarQube add a webhook to `http://<jenkins>:8080/sonarqube-webhook/` so `waitForQualityGate` returns.

The pipeline stages **SonarQube Analysis** and **Quality Gate** use these names.

## Note
`sonar-scanner` must be on the agent PATH inside `withSonarQubeEnv`. If the tool is configured through Tools, wrap with `tool 'sonar-scanner'` or install the CLI on the agent.
