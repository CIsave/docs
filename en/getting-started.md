# Getting started

Go from zero to your first CIsave job in about five minutes. No credit card needed.

## 1. Create an account

1. Open https://cisave.com and click **Sign up**.
2. Sign up with **GitHub** (recommended) or with email and password.
3. If you used email, click the link in the verification email.

To unlock the **1,500 free minutes per month**, your account needs a **verified email** and a **linked GitHub account**. Signing in with GitHub covers both.

## 2. Install the CIsave GitHub App

In the console (https://cisave.com/en/dashboard), open **GitHub** and click **Install GitHub App**. Choose your personal account or a GitHub organization, and select all repositories or only the ones you want to speed up.

## 3. Change one line

In any workflow under `.github/workflows/`, replace the runner:

```yaml
jobs:
  build:
-   runs-on: ubuntu-latest
+   runs-on: cisave-4vcpu-ubuntu-2404
    steps:
      - uses: actions/checkout@v4
      - run: make test
```

Commit and push. That's it — your existing steps, actions and secrets keep working.

## 4. Watch it run

Open **Jobs** in the console to see the job queue, live logs, duration and the exact cost of each run. Your workflow also appears as usual in the GitHub **Actions** tab.

## What's next

- Pick the right size in [Runners](runners.md).
- Migrate many repositories at once with the [migration PR wizard](migration.md).
- Learn how the free tier and overage work in [Billing](billing.md).
