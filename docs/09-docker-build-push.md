# Step 9: Docker image and push to JFrog

## Dockerfile
`app/Dockerfile` uses `node:20-alpine`, copies the two app files, runs as the unprivileged `node` user, and has a `/health` healthcheck.

## Local test
```bash
cd app
npm test
docker build -t advanced-cicd-demo-app:local .
docker run --rm -p 3000:3000 advanced-cicd-demo-app:local
curl localhost:3000/health
```

## In the pipeline
Stages **Docker Build** and **Push to JFrog**: build with tag `<BUILD_NUMBER>` and `latest`, log in with the `jfrog-registry` credential through `--password-stdin`, push both tags, log out.

## Verify
Artifactory -> Application -> Artifactory -> Artifacts -> `docker-local` shows the image and tags.
