# Troubleshooting

## My job is stuck on "Waiting for a runner to pick up this job"

- Check the label is spelled exactly as in [Runners](runners.md) (e.g. `cisave-4vcpu-ubuntu-2404`).
- Make sure the CIsave GitHub App is installed on that repository (**Console → GitHub**).
- On the free tier, at most 2 jobs run at once — others wait in the queue.
- Check the **Jobs** page in the console; it shows why a job was not admitted.

## "Free tier not available" / job rejected

- Verify your email and link your GitHub account.
- 8 vCPU and larger runners need a payment method.
- You may have used this month's 1,500 free minutes — check **Billing**.
- Pull requests from unapproved public forks don't run on the free tier.
- New GitHub accounts with no activity may need to add a card.

## Job stopped unexpectedly

- Free-tier jobs have shorter time limits; with a card, jobs can run up to 6 hours. Set `timeout-minutes:` explicitly.
- Out of memory? Choose a size with more RAM (e.g. `cisave-4vcpu-ubuntu-2404` has 16 GB).
- Jobs that look like cryptocurrency mining are stopped automatically.
- Your monthly spend limit may have been reached — see **Billing → Limits**.

## Command not found

The image includes common toolchains ([list](runners.md#preinstalled-toolchains)). For anything else, use the matching `actions/setup-*` action or `sudo apt-get install`.

## Architecture errors on ARM64

`exec format error` means an x86_64 binary on an ARM64 runner. Download the `arm64`/`aarch64` build, or use an x86_64 label for that job.

## Cache misses

- Cache keys must match exactly; print `hashFiles(...)` to debug.
- Caches unused for a long time are cleaned up by retention. See [Caching](caching.md).

## API returns 401 / 403

- 401: token missing, mistyped or revoked — create a new one in **Settings → API Tokens**.
- 403: the token belongs to a different organization.

## Still stuck?

Email support@cisave.com with the job ID from the **Jobs** page.
