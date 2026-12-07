# Step 5: GitHub integration

## Credentials
1. GitHub -> Settings -> Developer settings -> Personal access tokens. Create a token with `repo` and `admin:repo_hook` scopes.
2. Jenkins -> Manage Jenkins -> Credentials -> Global -> Add: kind **Username with password** (username = GitHub user, password = token) with ID `github-token`.

## Create the pipeline job
1. New Item -> Pipeline, name `advanced-cicd-pipeline`.
2. Pipeline -> Definition: **Pipeline script from SCM**.
3. SCM: Git, repository URL of your GitHub repo, credentials `github-token`, branch `*/main`.
4. Script Path: `jenkins/Jenkinsfile`.
5. Build Triggers: tick **GitHub hook trigger for GITScm polling**.
6. Save and click Build Now once to confirm the checkout works.

## GitLab note
If you host the pipeline source on GitLab instead, use the GitLab plugin and a GitLab access token. The Jenkinsfile is host-agnostic except for the `githubPush()` trigger.
