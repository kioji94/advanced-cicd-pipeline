# Step 6: Webhook trigger setup

1. GitHub repo -> Settings -> Webhooks -> Add webhook.
2. Payload URL: `http://<jenkins_master_public_ip>:8080/github-webhook/` (keep the trailing slash).
3. Content type: `application/json`. Events: **Just the push event**. Active: on.
4. Save. GitHub shows a green check after the first delivery.

## Important: security group
GitHub sends from public IPs, but the Jenkins security group only allows your IP on 8080. Either:
- Add GitHub hook IP ranges (`curl https://api.github.com/meta`, key `hooks`) to the 8080 ingress rule, or
- Use a tunnel or reverse proxy for practice, or
- Poll SCM (`H/2 * * * *`) as a fallback trigger.

## Test
```bash
git commit --allow-empty -m "trigger pipeline" && git push
```
A new build should start within seconds. Check Recent Deliveries in the webhook page if not.
