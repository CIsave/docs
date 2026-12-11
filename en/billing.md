# Billing

Simple, transparent, and you only pay for what you use.

## Per-second billing

Every job is billed for its exact duration in seconds, at the rate listed in [Runners](runners.md). A 47-second test run costs 47 seconds — not a full minute.

## Free tier: 1,500 minutes every month

- **1,500 free minutes per month**, no credit card required.
- Minutes are **2-vCPU-normalized**: one minute on a 1 or 2 vCPU runner uses 1 free minute; one minute on a 4 vCPU runner uses 2.
- The free tier applies to **1–4 vCPU** runners. **8 vCPU and larger are paid** from the first second.
- The allowance resets on the 1st of every month. Unused minutes don't roll over.

### Eligibility and fair use

To keep the free tier available for real developers, CIsave applies these rules:

- Your account needs a **verified email** and a **linked GitHub account**.
- Disposable email addresses are not accepted, and email aliases (such as `name+tag@`) count as the same address.
- **One free allowance per person.** Creating extra accounts or GitHub organizations doesn't create extra free minutes — they share one monthly pool.
- Very new GitHub accounts with no activity may be asked to add a card before running jobs.
- On the free tier: up to **2 concurrent jobs**, and pull requests from unapproved public forks don't run.
- Cryptocurrency mining, spam and other abuse are prohibited and detected automatically; offending jobs are stopped and accounts may be suspended.

Adding a payment method lifts the free-tier limits.

## Adding a card

Go to **Billing → Payment method** and add a card (processed securely by Stripe; CIsave never stores card numbers). With a card on file:

- You can use all runner sizes, including 8–32 vCPU.
- Usage beyond the free allowance is charged automatically.
- Job timeouts up to 6 hours.

## Storage and egress

- 100 GB cache storage free per organization, then **$0.08 per GB-month**.
- **$0 egress**, always.

## Invoices and exports

- Monthly invoices are emailed and available under **Billing**.
- Download detailed usage per job as CSV (**Billing → Export CSV**).

## Spend limits and alerts

Set a monthly spend limit and alert thresholds under **Billing → Limits**. You'll be emailed as you approach the limit; when it's reached, new paid jobs are paused until you raise it — no surprise bills.

## Share links

Need your finance team to see the numbers? Create a **read-only share link** under **Billing → Share**. Anyone with the link can view the billing summary but cannot change anything.

## Discount codes

Have a promo code? Redeem it under **Billing → Discount**.

See also: [FAQ](faq.md).
