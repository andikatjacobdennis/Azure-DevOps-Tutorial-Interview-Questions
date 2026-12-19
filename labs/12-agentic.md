# Lab 12: An agent fixes a bug

Video 12: Agentic DevOps and the exam recap. **Free:** agent mode in VS Code works on the free GitHub Copilot plan.
**Optional, needs a paid plan:** the Copilot coding agent (task 7). About 45 minutes.

You need: your GitHub repository and Azure DevOps project from lab 9, with the Azure Boards app connected to GitHub
(`AB#` links work), the ruleset on `main` and the `build / build` check. VS Code with GitHub Copilot, the .NET 10 SDK
and Git.

## Tasks

1. Add instructions for Copilot to your repository.
2. Create a small bug in Boards.
3. Add the Azure DevOps and GitHub MCP servers in VS Code.
4. Ask the agent to fix the bug and open a pull request. Allow each step yourself.
5. Review the pull request, and merge it.
6. Check that the bug is resolved, and that dev has the fix.
7. Optional, paid plan: send a work item to the Copilot coding agent.

## Steps

### 1. Instructions for Copilot

Copy [`.github/copilot-instructions.md`](../code/OrderApp-GitHub/.github/copilot-instructions.md) to the
`.github` folder of your repository. Copilot reads it before every task in the repository. It says how to build and
test, that every bug fix needs a test, where the price rules are, and which files the agent must not change.

Also copy [`.github/workflows/copilot-setup-steps.yml`](../code/OrderApp-GitHub/.github/workflows/copilot-setup-steps.yml).
Only the Copilot coding agent uses it (task 7), to prepare the computer it works on. The job must be called
`copilot-setup-steps`.

Merge both files through a pull request, like any other change.

### 2. A bug in Boards

In your project, **Boards**, **Work items**, **New Work Item**, **Bug**:

- Title: `A negative amount gives a negative total`
- Repro Steps: On the dev website, open `/total?amount=-100`. **Expected:** 400 Bad Request, with the message "The
  amount cannot be negative." **Actual:** 200 OK, and the total is -90.
- Severity `3 - Medium`, Priority `2`.

Save it, and note its number. Below, it is `16`; use yours.

### 3. Two MCP servers

Clone your GitHub repository and open it in VS Code. Copy [`.vscode/mcp.json`](../code/OrderApp-GitHub/.vscode/mcp.json)
into it, and change `AjdcodeTutorial` to your organization:

```json
{
  "servers": {
    "azure-devops": {
      "type": "http",
      "url": "https://mcp.dev.azure.com/<your-org>",
      "headers": { "X-MCP-Toolsets": "wit" }
    },
    "github": {
      "type": "http",
      "url": "https://api.githubcopilot.com/mcp/",
      "headers": { "X-MCP-Toolsets": "repos,pull_requests" }
    }
  }
}
```

`X-MCP-Toolsets` turns on only the tools the agent needs: work items in Azure DevOps, and repositories and pull
requests in GitHub. Start both servers from the **Start** link above each one. The first time, each one asks you to
sign in: Azure DevOps with your Microsoft account, GitHub with your GitHub account. **Expected:** both show
**Running**.

Do not commit `mcp.json` if it has your own organization name and you do not want it in a public repository.

### 4. The agent fixes the bug

Open **Chat**, pick **Agent**, and keep **Manual permissions** (the agent asks before every command and tool call).
Type, with your own numbers and names:

```text
Fix bug 16 in the Azure DevOps project OrderApp. Read it with the Azure DevOps tools.
Change the code, add MSTest tests, and run dotnet test. When the tests pass, push the
change to a new branch fix/negative-amount in <you>/<repo> with the GitHub tools, and
open a pull request. Its description must say Fixes AB#16.
```

Read every request before you allow it, and allow each one **once**. **Expected**, in about 5 to 10 minutes:

- it reads the bug through the Azure DevOps MCP server,
- it edits 3 files: the discount rule, `/total` in `Program.cs`, and a new test,
- it asks to run `dotnet test OrderApp.slnx`: **Passed: 3, Failed: 0**,
- it asks to create the branch, push the files, and open the pull request,
- the GitHub MCP server shows a pull request form in the chat. Check the title and the description, and click
  **Create pull request**.

### 5. Review and merge

Open the pull request on GitHub. **Expected:** `Fixes AB#16` is a link to your bug, and the checks pass.

Read every change in **Files changed** before you merge. Ask:

- Does it fix the bug, and only the bug?
- Is there a test, and does it test the right thing?
- Did it change files the instructions said not to change?
- Did it add secrets, packages or permissions?

Then **Squash and merge**.

### 6. Check the result

- In Boards, open your bug. **Expected:** State **Resolved**, Reason **Fixed**, updated by Azure Boards, with
  links to the pull request and the commit in **Development**.
- The merge runs `ci.yml`. Approve the `dev` deployment. Then:

```powershell
$dev = "https://<your-dev-web-app>.azurewebsites.net"
irm "$dev/total?amount=100"                   # 90
$r = iwr "$dev/total?amount=-100" -SkipHttpErrorCheck
$r.StatusCode                                  # 400
$r.Content                                     # {"message":"The amount cannot be negative."}
```

### 7. Optional, paid plan: the Copilot coding agent

The Copilot coding agent works in the cloud, on a GitHub Actions computer, and opens a draft pull request. It needs a
paid Copilot plan, with the coding agent turned on for the repository.

Create another small bug. On the work item, click the **Copilot** button, then **Create a pull request with GitHub
Copilot**. Pick your repository and the branch `main`, and **Create**. Copilot works for some minutes, then the work
item links to a draft pull request. Open its session log from the pull request: it shows every command the agent
ran. Review it like task 5.

## Check yourself

- The pull request has a new test, and the checks passed.
- Its description links the bug with `AB#`.
- You read every change before you merged.
- The bug moved to **Resolved** by itself.
- On dev, `-100` returns 400.

## Solutions and common problems

- **The Azure DevOps server says Authentication Required.** Click it and sign in with the Microsoft account that is
  a member of your organization. It can start only after your first chat message.
- **The agent cannot find the bug.** Check the organization name in `mcp.json`, and that `X-MCP-Toolsets` has
  `wit`. Give the project name in the prompt.
- **The agent wants to push to `main`.** Click **Skip**, and tell it to use a new branch. Your ruleset blocks pushes
  to `main` anyway.
- **Copilot says it has used its free requests.** The free plan has a monthly limit. Wait for the next month, or
  pick a model that costs fewer requests.
- **`Fixes AB#16` is not a link.** The Azure Boards app is not connected to this repository. See lab 9.
- **The bug stays Active after the merge.** The pull request must say `Fixes AB#16` (or `Fix`, `Fixed`), and it must
  be merged into the default branch.
- **Task 7 says: GitHub response was: Forbidden.** Your account is on the free Copilot plan, or the coding agent is
  turned off for the repository. You can check your plan at github.com/settings/copilot. Do tasks 1 to 6 instead:
  they teach the same loop.
- **A red sign at the end of a file in Files changed.** The file has no new line at the end. It does not change what
  the code does, but you can ask the agent to add one.
