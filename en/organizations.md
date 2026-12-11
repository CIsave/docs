# Organizations

Everything in CIsave — runners, jobs, cache storage, billing — belongs to an **organization**.

## Personal account vs. GitHub organization

| | Personal | GitHub organization |
|---|---|---|
| Created | Automatically when you sign up | When you install the CIsave GitHub App on a GitHub org |
| Repositories | Your personal repos | The org's repos |
| Billing | Your own | Shared by the org |
| Cache storage | 100 GB free | 100 GB free |

Switch between organizations with the organization picker at the top of the console.

## Signing in with GitHub

Click **Continue with GitHub** on the login page. CIsave uses GitHub OAuth and only asks for the permissions needed to identify you and list the organizations you belong to. Signing in with GitHub also verifies your email for the [free tier](billing.md).

## Connecting a GitHub organization

1. In the console, open **GitHub → Install GitHub App**.
2. Choose the GitHub organization (you need to be an owner, or ask one to approve).
3. Select repositories.

Jobs from those repositories that use a `cisave-*` label now run on CIsave and are billed to that organization.

## Members

Members of the GitHub organization who sign in to CIsave can see the organization's jobs and usage. Owners manage billing, API tokens and settings. All important actions are recorded in the **Audit log**.

## Free minutes and multiple organizations

The free allowance is per person, not per organization: personal and GitHub organizations created by the same person share one monthly pool. See [Billing](billing.md).
