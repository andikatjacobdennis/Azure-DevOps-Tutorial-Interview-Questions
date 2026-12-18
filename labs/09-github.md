# Lab 9: GitHub Actions and Azure DevOps together

Video 9: GitHub Actions and Azure DevOps together. **Free on a public repo.** Task 7 is optional: it deploys to the
free F1 dev web app from lab 8, so delete the resource group at the end. About 45 minutes.

You need: a GitHub account, your Azure DevOps project with a user story, and (for task 7) the dev web app and Key Vault
from labs 6 and 8.

## Tasks

1. Put OrderApp in a new **public** GitHub repository.
2. Add the reusable build workflow.
3. Add the CI workflow.
4. Add a ruleset on `main`.
5. Try to push straight to `main`: it must fail.
6. Connect Azure Boards, and open a pull request with `AB#` and your story number.
7. Optional: deploy to dev with OpenID Connect (no secret), after an approval.
8. Optional: build the GitHub repo with Azure Pipelines too.

## Steps

### 1. A public repo

Create a public repository called `OrderApp` and push the `code/OrderApp` folder of this repository to it
(`OrderApp.slnx`, `src`, `tests`). Run `dotnet test` once on your machine first: 2 tests pass.

### 2. The reusable build workflow

Copy [`code/OrderApp-GitHub/.github/workflows/build.yml`](../code/OrderApp-GitHub/.github/workflows/build.yml).
Its trigger is `workflow_call`, so other workflows call it with `uses:`. It builds, tests, publishes and keeps the app
as the artifact `app`.

### 3. The CI workflow

Copy [`ci.yml`](../code/OrderApp-GitHub/.github/workflows/ci.yml). If you skip task 7, delete the `deploy-dev` job.
Push to `main` (the ruleset is not there yet).

**Expected:** the **Actions** tab shows a run of **CI/CD** with the job `build / build`, green in about a minute.

### 4. A ruleset on main

**Settings**, **Rules**, **Rulesets**, **New ruleset**, **New branch ruleset**:

- Ruleset Name: `main`; Enforcement status: **Active**; leave the bypass list empty.
- Target branches: **Add target**, **Include default branch**.
- Rules: **Restrict deletions**, **Block force pushes**, **Require a pull request before merging** (0 approvals is fine
  when you work alone), **Require status checks to pass**, **Add checks**: `build / build`.
- **Create**.

### 5. Try to push to main

Change any file, commit, and `git push origin main`.

**Expected:** `GH013: Repository rule violations found for refs/heads/main`, with "Changes must be made through a pull
request" and "Required status check "build / build" is expected".

Keep the commit: `git branch my-change`, `git reset --hard origin/main`, `git switch my-change`, and push the branch.

### 6. Azure Boards and AB#

In Azure DevOps: **Project settings**, **Boards**, **GitHub connections**, **Connect your GitHub account**. Choose your
account, tick **only** your OrderApp repository, **Save**. GitHub opens: check that **Only select repositories** shows
OrderApp, then **Approve, Install & Authorize**.

Open a pull request from your branch. In its description write `Fixes AB#<your story id>`.

**Expected:** within a minute, `AB#<id>` becomes a link, and the pull request lists the story under **Development**.
When `build / build` passes, **Squash and merge**. The story is now **Closed**, and shows the pull request and the
commit under **Development**.

### 7. Optional: deploy to dev with no secret

1. In GitHub: **Settings**, **Environments**, **New environment** `dev`. Add yourself as a **Required reviewer**, and
   under **Deployment branches and tags** allow only `main`.
2. In Microsoft Entra, on the app registration that your lab 6 service connection uses (or a new one), add a
   **federated credential**: scenario **GitHub Actions deploying Azure resources**, your organization and repository,
   entity **Environment**, name `dev`. Give the app **Contributor** on the resource group and **Key Vault Secrets User**
   on the vault.
3. In GitHub: **Settings**, **Secrets and variables**, **Actions**, add `AZURE_CLIENT_ID`, `AZURE_TENANT_ID` and
   `AZURE_SUBSCRIPTION_ID`. None of them is a password.
4. In `ci.yml`, change the web app, resource group and vault names to yours, and merge.

**Expected:** `deploy-dev` waits: **Review deployments**, tick `dev`, **Approve and deploy**. The log shows
`The key is: ***`, and the last step prints `Running version: github-<run number>` and
`/total?amount=100 returns: 90`.

### 8. Optional: Azure Pipelines from GitHub

In Azure DevOps: **Pipelines**, **New pipeline**, **GitHub**. Install the **Azure Pipelines** app on GitHub for your
OrderApp repository only, then pick the repository. The wizard finds
[`azure-pipelines.yml`](../code/OrderApp-GitHub/azure-pipelines.yml). **Run**.

**Expected:** the run builds the code from GitHub and 2 tests pass. In GitHub, the commit's checks show the Azure
Pipelines check next to the Actions checks.

### Clean up

If you did task 7: `az group delete --name <your-rg>`, and delete the federated credential. You can keep the GitHub
repository, or delete it in **Settings**, **Danger Zone**. To remove the apps from GitHub: **Settings**,
**Applications**, **Installed GitHub Apps**, **Configure**, **Uninstall**.

## Check yourself

- Every pull request runs `build / build`.
- A direct push to `main` is rejected.
- The story shows your pull request and commit, and was closed by the merge.
- Optional: the log shows `***` instead of the key.

## Solutions and common problems

- **`AADSTS700213: No matching federated identity record found for presented assertion subject`.** The subject that
  GitHub sent is not the one you registered. New repositories can send a subject with IDs in it, like
  `repo:owner@123/OrderApp@456:environment:dev`. Copy the subject from the error message into the federated
  credential, then **Re-run failed jobs**.
- **`Error: Unable to get ACTIONS_ID_TOKEN_REQUEST_URL`.** The job has no `permissions: id-token: write`.
- **The deploy job never waits.** The job must name `environment: dev`, and the environment must have a required
  reviewer.
- **`AB#12` stays plain text.** The Azure Boards app is not installed on this repository, or the connection is in
  another Azure DevOps project. Check **Installed GitHub Apps** in GitHub, and **GitHub connections** in the project.
  Edit the description again after you fix it.
- **The merge button is grey.** The ruleset waits for `build / build`. Its name must match the check's name exactly.
- **New pipeline only offers "Authorize Azure Pipelines (OAuth)".** That asks for all your repositories. Install the
  Azure Pipelines app for one repository instead, from github.com/apps/azure-pipelines, then start the wizard again.
- **Warning: Node.js 20 actions are deprecated.** Use the newest major versions of the actions, as in this repository.
