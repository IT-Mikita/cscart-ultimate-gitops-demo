# Deployment runbook

## GitHub configuration

Create environments named `staging` and `production`. Add these values to each environment:

| Type | Name | Example purpose |
| --- | --- | --- |
| Secret | `DEPLOY_HOST` | SSH host, never committed |
| Secret | `DEPLOY_USER` | Restricted deploy user |
| Secret | `DEPLOY_SSH_KEY` | Private key for that environment |
| Secret | `DEPLOY_KNOWN_HOSTS` | Pinned host fingerprint |
| Variable | `DEPLOY_PATH` | CS-Cart document root |
| Variable | `HEALTHCHECK_URL` | Public storefront URL checked after deploy |
| Variable | `DEMO_MODE` | `false` for a real server |

For production, enable required reviewers in the GitHub Environment when the account plan supports it.

## Release flow

1. Branch from `dev` and implement a focused change.
2. Open a pull request into `dev`; CI validates PHP, repository boundaries and secrets.
3. Merge and verify the automatic staging deployment.
4. Perform browser smoke tests on both Ultimate storefronts.
5. Open `dev` → `main`, review the diff and merge.
6. Verify the production Action and its automatic storefront health check.

The health check follows redirects and accepts a final HTTP `2xx` or `3xx` response. It retries transient failures five times without printing a response body or any deployment secrets.

## Rollback

Use Git to revert the faulty merge commit and push the revert to the affected branch. The same workflow redeploys the previous code state. Database migrations require a separate, reviewed rollback procedure and are intentionally outside this code-only example.

## Server-side safety

- deploy with an unprivileged SSH user;
- allow access only to the CS-Cart code directory;
- pin `known_hosts` instead of disabling host verification;
- keep database credentials in `config.local.php` on the server;
- keep backups and user uploads outside the deployment artifact;
- take scheduled server-side backups independently of GitHub Actions.
