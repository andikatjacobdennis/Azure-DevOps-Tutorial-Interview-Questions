# Lab 3: Protect your main branch

Video 3: Azure Repos and source control strategy. Free. About 30 minutes.

You need: your own Azure DevOps organization and project from lab 1, the user story from lab 2, and Git for Windows
(it brings Git Credential Manager).

## Tasks

1. Clone your project's repository and push the OrderApp code from the `code/OrderApp` folder of this repository.
2. On `main`, turn on two branch policies: **Require a minimum number of reviewers** (1) and **Check for linked
   work items** (Required).
3. Change the README on `main`, commit, and push directly. See it refused.
4. Make a branch `feature/discount`, change the discount to 10%, add the test, and commit with your story's number
   (`#1` or your own number) in the message. Push it, and open a pull request.
5. Satisfy the policies, and complete the pull request with **Squash commit**.

**No second person?** In the minimum reviewers policy, tick **Allow requestors to approve their own changes**.

## Steps

### 1. Clone and push

```cmd
git clone https://dev.azure.com/<your-org>/<your-project>/_git/<your-project>
```

Git Credential Manager opens a sign-in window. Sign in with the account you use for Azure DevOps. Do not make a
personal access token for this.

Copy the files of `code/OrderApp` into the new folder, then:

```cmd
cd <your-project>
git add .
git commit -m "First version of OrderApp"
git push -u origin main
```

**Expected:** Repos, Files shows the code and the README.

### 2. Branch policies

Project settings, Repositories, your repository, Policies. Under **Branch Policies**, click `main`.

- Require a minimum number of reviewers: On. Minimum: 1. Leave **Allow requestors to approve their own changes**
  off, unless you work alone.
- Check for linked work items: On, Required.

### 3. Push to main directly

```cmd
echo - Run it with: dotnet run --project src/OrderApp>> README.md
git commit -am "Add how to run it"
git push
```

**Expected:** `TF402455: Pushes to this branch are not permitted; you must use a pull request to update this branch.`

Undo your local commit, so your `main` matches the server again:

```cmd
git reset --hard origin/main
```

### 4. A branch and a pull request

```cmd
git switch -c feature/discount
```

In `src/OrderApp.Discounts/Discount.cs`:

```csharp
public static decimal Apply(decimal amount) => amount * 0.9m;
```

In `tests/OrderApp.Tests/DiscountTests.cs`, add:

```csharp
[TestMethod]
public void Total_of_100_is_90()
{
    Assert.AreEqual(90m, Discount.Apply(100m));
}
```

```cmd
dotnet test
git commit -am "Add a 10% discount, work item #1"
git push -u origin feature/discount
```

In Repos, click **Create a pull request**. Link your story under **Work items to link**, and add a reviewer.

### 5. Complete it

Ask your reviewer to approve (or approve it yourself, if you turned that setting on). Click **Complete**, choose
**Squash commit**, tick **Delete feature/discount after merging**, and complete.

## Check yourself

- The direct push said `TF402455`.
- The pull request showed the two policies, first not met, then all green.
- `main` has one new commit, because you chose squash.
- Your story's **Development** section lists the commit and the pull request.

## Solutions and common problems

- **The push to main was not refused.** A policy must be **On** and saved, on the branch `main` (not on all
  branches). Project Administrators may also have **Bypass policies when pushing**: check the repository's
  Security tab.
- **The work item is not linked.** The commit message needs `#` and the number, with commit mention linking on
  (Repository settings). Or link the work item in the pull request.
- **You can't approve your own pull request.** That is the policy working. Turn on **Allow requestors to approve
  their own changes** if you work alone.
- **Git asks for a password.** Update Git for Windows, so Git Credential Manager can sign you in. Never type your
  account password into Git.
