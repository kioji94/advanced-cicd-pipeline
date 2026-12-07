# Step 9: image built by the Jenkins pipeline and pushed to JFrog Artifactory.
FROM node:20-alpine

ENV NODE_ENV=production

WORKDIR /app

COPY package.json ./
COPY server.js ./

# The node image ships an unprivileged "node" user (uid/gid 1000). Use the
# numeric id so Kubernetes runAsNonRoot can verify it. Never run as root.
USER 1000:1000

EXPOSE 3000

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD ["wget", "-q", "--spider", "http://127.0.0.1:3000/health"]

CMD ["node", "server.js"]
