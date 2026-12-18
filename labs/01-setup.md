# Lab 1: Your free lab

Video 1: Azure DevOps, the certification and your free lab. Free. About 30 minutes.

## Tasks

1. Create a free Azure DevOps organization.
2. Create a private project with Git and the Agile process.
3. Check Parallel jobs, and ask for the free grant if it shows 0.
4. Create a free GitHub account.
5. Install Git, the .NET 10 SDK, the Azure CLI and VS Code.
6. Sign in with `az login` and show your project with `az rest`.

## Steps

### 1. An organization

Go to <https://dev.azure.com> and sign in with a Microsoft account. Choose **New organization**, give it a name
(for example `yourname-lab`) and a region near you.

### 2. A project

**+ New project**. Name `OrderApp`, visibility **Private**. Under **Advanced**: version control **Git**, work item
process **Agile**. **Create**.

**Expected:** the project page shows Boards, Repos, Pipelines, Test Plans and Artifacts on the left.

### 3. Parallel jobs

Organization settings (bottom left), **Pipelines**, **Parallel jobs**. Look at **Microsoft-hosted**.

- If it shows **1** free parallel job, you are ready for video 4.
- If it shows **0**, fill in the free grant form: <https://aka.ms/azpipelines-parallelism-request>. The answer can
  take a few days. Ask now.

### 4. GitHub

Create a free account at <https://github.com>. We use it from video 9.

### 5. Tools

Install, then open a new terminal and check each one:

```powershell
git --version
dotnet --version
az --version
code --version
```

- Git: <https://git-scm.com>
- .NET 10 SDK: <https://dotnet.microsoft.com/download>
- Azure CLI: <https://learn.microsoft.com/cli/azure/install-azure-cli>
- VS Code: <https://code.visualstudio.com>

### 6. Sign in, and show your project

```powershell
az login --use-device-code --allow-no-subscriptions --output none
```

Open the page it shows, type the code, and sign in there. Then (change `ORG`):

```powershell
az rest --resource 499b84ac-1321-427f-aa17-267ca6975798 --url "https://dev.azure.com/ORG/_apis/projects/OrderApp?api-version=7.1" --query "{name:name, visibility:visibility, state:state}"
```

`499b84ac-1321-427f-aa17-267ca6975798` is the fixed ID of Azure DevOps. It is the same for everyone.

**Expected:**

```json
{
  "name": "OrderApp",
  "state": "wellFormed",
  "visibility": "private"
}
```

### Optional: the azure-devops extension

```powershell
az extension add --name azure-devops
az devops configure --defaults organization=https://dev.azure.com/ORG project=OrderApp
az devops project show --project OrderApp --query "{name:name, visibility:visibility}"
```

With some accounts this asks for a personal access token. If it does, create one with the smallest scope
(**Project and Team: Read**) and a short expiry, and run `az devops login`, which asks for it without showing it.
Never paste a token into a file or a script.

## Check yourself

- Your project page shows Boards, Repos, Pipelines, Test Plans and Artifacts.
- `az rest` prints your project, `private` and `wellFormed`.
- `git`, `dotnet` and `az` all print a version.

## Solutions and common problems

- **`az rest` says 401 or "not authorized".** You signed in with a different account from the one that owns the
  organization. Run `az logout`, then `az login --use-device-code` again with the right account.
- **"No subscriptions found".** That is fine for this lab: `--allow-no-subscriptions` lets you sign in without an
  Azure subscription.
- **`az` is not found.** Close and open the terminal after you install it.
- **The project is not found (404).** Check the organization name in the address, and the project name.
