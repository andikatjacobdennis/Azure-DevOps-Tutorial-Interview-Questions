# Lab 2: Plan the work

Video 2: Azure Boards, metrics and your first AI helper. Free. About 30 minutes.

You need: the `OrderApp` project from lab 1. For task 6: VS Code and a GitHub account with GitHub Copilot (the free
plan is enough). The remote MCP server needs an organization connected to Microsoft Entra ID.

## Tasks

1. A user story with acceptance criteria and two tasks.
2. Sprint 1 with dates; move the story into it.
3. A query: open work in the current sprint.
4. A dashboard: the query, a burndown and cycle time.
5. A wiki page with a Mermaid diagram.
6. Copilot and the Azure DevOps MCP server: add a task, and check it.

## Steps

### 1. A story and its tasks

Boards, **Work items**, **+ New Work Item**, **User Story**.

- Title: `Add a 10% discount`
- Description: `As a customer, I want 10% off my order, so that I pay less.`
- Acceptance criteria: `GET /total?amount=100 returns 90.`
- Story points: `3`

**Save**. Then, in the story's **Related Work** area, **Add link**, **New item**, **Task**: add
`Write the discount code` and `Write the tests`.

### 2. A sprint

Project settings, **Boards**, **Project configuration**, **Iterations**. Give **Sprint 1** a start date (today) and an
end date (two weeks from today). Project settings, **Team configuration**, **Iterations**: make sure Sprint 1 is
selected for your team.

Open the story and set **Iteration** to `OrderApp\Sprint 1`. Do the same for both tasks.

**Expected:** Boards, **Sprints**, Sprint 1: the taskboard shows the story with its two tasks under it.

### 3. A query

Boards, **Queries**, **+ New query**:

| Field | Operator | Value |
| --- | --- | --- |
| Iteration Path | `=` | `@CurrentIteration` |
| State | `<>` | `Closed` |

**Save query** as `Open work this sprint`, in **Shared Queries**.

### 4. A dashboard

Overview, **Dashboards**, **+ New dashboard**, name `OrderApp`. **Add a widget**:

- **Query tile**, using `Open work this sprint`.
- **Sprint burndown**, for your team.
- **Cycle time**, for user stories.

Charts based on Analytics can take a few minutes to show new work items.

### 5. A wiki page

Overview, **Wiki**, **Create project wiki**. Add a page `How an order is priced`:

````markdown
The discount is applied before the total is shown.

::: mermaid
graph LR
  A[Order amount] --> B[Discount 10%]
  B --> C[Total]
:::
````

**Expected:** after **Save**, the page shows a diagram, not the text.

### 6. Copilot and the Azure DevOps MCP server

In VS Code, sign in to GitHub Copilot. In your project folder, create `.vscode/mcp.json`. Put your organization's
name at the end of the URL:

```json
{
  "servers": {
    "azure-devops": {
      "type": "http",
      "url": "https://mcp.dev.azure.com/YourOrganization",
      "headers": {
        "X-MCP-Toolsets": "wit,work"
      }
    }
  },
  "inputs": []
}
```

`X-MCP-Toolsets` turns on only the work item tools. Leave the header out to get all of them.

Open Copilot Chat in **Agent** mode and ask:

> In the OrderApp project, show the user story "Add a 10% discount" and its child tasks.

The first time, VS Code asks you to sign in with your Microsoft account. Then the server starts, and the codelens
above `"azure-devops"` says **Running**. Copilot asks before each tool call: read it, then **Allow Once**.

Then ask:

> Add a task under story #1 called "Check the total on the dev website".

Use your story's number. Copilot shows the tool call (Manage work items, `add_child`) and asks before it runs it.
Read what it will do (the parent and the title), then **Allow Once**.

**Expected:** in Boards, the new task is a child of your story.

## Check yourself

- The taskboard shows your tasks under the story.
- The query returns the open work.
- The wiki shows the diagram, not the text.
- The task made by Copilot is a child of your story.

## Solutions and common problems

- **The story is not on the Sprint 1 board.** Its Iteration is still the root (`OrderApp`). Set it to
  `OrderApp\Sprint 1`.
- **`@CurrentIteration` returns nothing.** Sprint 1 has no dates, or today is not inside them, or the sprint is not
  selected for your team.
- **The burndown or cycle time widget says there is no data.** Analytics updates every few minutes. Cycle time needs
  at least one closed story.
- **The MCP server does not start.** Click the codelens above `"azure-devops"`, **Show Output**, and read the error.
  "Cannot start an MCP server before the session runtime has been created": send Copilot a message first.
  "Requires authentication": sign in again with the account that is in your organization.
- **Copilot did something you did not expect.** It only acts after you click **Allow**. Read each tool call first.
  Undo by changing or deleting the work item.

No second person? Every task works with one account.
