# FAQ

**How much can I save?**
CIsave runners cost a fraction of GitHub-hosted runner prices, are billed per second instead of per rounded minute, and ARM64 runners save another ~10%. Use the calculator on https://cisave.com or the A2A `estimate_cost` skill ([A2A](a2a.md)) with your own numbers.

**Do I need a credit card to start?**
No. Verify your email and link GitHub to get 1,500 free minutes every month. See [Billing](billing.md).

**Which runners are covered by the free tier?**
1–4 vCPU runners. 8 vCPU and larger are paid. A minute on 4 vCPU uses 2 free minutes.

**Do I have to rewrite my workflows?**
No — change `runs-on:`. See [Migration](migration.md).

**Do macOS or Windows runners exist?**
Not today. CIsave runners are Ubuntu 24.04 on x86_64 and ARM64.

**Does `actions/cache` work?**
Yes, and it's faster on CIsave with 100 GB free per organization. See [Caching](caching.md).

**Are there egress or data transfer fees?**
No. $0 egress.

**Can I use Docker and `services:` containers?**
Yes. Docker and BuildKit are preinstalled.

**Is my code safe?**
Every job runs on a fresh, isolated machine that is destroyed afterwards. See [Security](security.md).

**Can I set a budget?**
Yes — spend limits and alerts under **Billing → Limits**.

**How do I cancel?**
Change `runs-on:` back and uninstall the GitHub App. No contracts, no lock-in.

**Can AI agents use CIsave?**
Yes, via the [A2A protocol](a2a.md) or the [REST API](api.md).
