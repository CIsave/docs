# Security

Your code and secrets deserve a clean machine every time.

## Ephemeral, single-use runners

- Every job gets a **brand-new machine** booted from a clean image.
- When the job finishes, the machine is **destroyed**. Nothing — files, credentials, Docker layers, processes — carries over to the next job.
- No machine is ever shared between jobs, repositories or customers.

## Isolation

- Each runner is an isolated virtual machine with its own kernel, disk and network stack — not a shared container.
- Runners registered for your organization only pick up jobs from your organization.

## Secrets

- GitHub Actions secrets are delivered by GitHub to the runner at job time, exactly as on GitHub-hosted runners. CIsave does not store your repository secrets.
- Secrets are masked in logs by the Actions runner as usual.
- Use GitHub's OIDC (`id-token: write`) for cloud deployments instead of long-lived keys — it works on CIsave runners.

## Cache data

Caches are scoped to your organization and are only readable by your jobs. See [Caching](caching.md).

## Accounts and API access

- Sign in with GitHub OAuth; CIsave requests only the permissions it needs.
- API tokens can be revoked instantly in **Settings → API Tokens**.
- Card data is handled by Stripe and never touches CIsave servers.
- Important account actions are recorded in the **Audit log**.

## Abuse prevention

Automated detection stops cryptocurrency mining and other abuse, which keeps the platform fast and reliable for everyone. See [Billing → Eligibility and fair use](billing.md#eligibility-and-fair-use).

## Reporting a vulnerability

Please email security@cisave.com. We respond quickly and appreciate responsible disclosure.
