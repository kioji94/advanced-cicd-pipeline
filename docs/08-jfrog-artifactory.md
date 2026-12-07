# Step 8: JFrog Artifactory integration

1. Create a free JFrog cloud instance (jfrog.com/start-free) or self-host Artifactory.
2. Create a **Docker** local repository named `docker-local`.
3. Create a user or access token with deploy permission to it.
4. In Jenkins add credentials: Username with password, ID `jfrog-registry`.
5. Edit `JFROG_REGISTRY` and `JFROG_REPO` in `jenkins/Jenkinsfile` and the image in `kubernetes/deployment.yaml`.

The registry host depends on your JFrog setup. Check Artifactory -> repository -> Set Me Up -> Docker for the exact login host and image path format. Cloud instances commonly use `<name>.jfrog.io/<repo>/<image>:<tag>`, but a path-based or port-based setup on self-hosted Artifactory looks different.

## Test
```bash
docker login <registry-host>
docker pull hello-world && docker tag hello-world <registry-host>/docker-local/hello:1 && docker push <registry-host>/docker-local/hello:1
```
