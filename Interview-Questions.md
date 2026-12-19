# Azure DevOps interview questions

Every question below is asked, and answered, in the video series. Each answer has the short points to say first, then the full answer in plain words. Questions for later videos are added as each video comes out.

Back to the [README](README.md).

## Contents

- [Video 1: Azure DevOps, the certification and your free lab](#video-1) (5 questions)
- [Video 2: Azure Boards, metrics and your first AI helper](#video-2) (7 questions)
- [Video 3: Azure Repos and source control strategy](#video-3) (6 questions)
- [Video 4: CI with Azure Pipelines: agents, tests and quality gates](#video-4) (5 questions)
- [Video 5: Advanced YAML and reusable pipelines](#video-5) (5 questions)
- [Video 6: Identities, secrets and secretless sign-in](#video-6) (5 questions)
- [Video 7: Packages: Azure Artifacts and GitHub Packages](#video-7) (5 questions)
- [Video 8: CD, infrastructure as code and deployment strategies](#video-8) (6 questions)
- [Video 9: GitHub Actions and Azure DevOps together](#video-9) (6 questions)
- [Video 10: Security and compliance](#video-10) (5 questions)
- [Video 11: Monitoring with Application Insights and KQL](#video-11) (6 questions)
- [Video 12: Agentic DevOps and the exam recap](#video-12) (6 questions)

<a id="video-1"></a>

## Video 1: Azure DevOps, the certification and your free lab

### 1. What are the five services of Azure DevOps, and what does each one do?

**In short: Boards, Repos, Pipelines, Test Plans, Artifacts.**

- Boards: work items and sprints
- Repos: Git repositories and pull requests
- Pipelines: CI/CD
- Test Plans: manual and exploratory tests
- Artifacts: package feeds

Boards plans and tracks the work. Repos stores the code in Git and runs pull requests. Pipelines builds, tests and deploys. Test Plans manages manual and exploratory testing. And Artifacts hosts package feeds, such as NuGet and npm.
### 2. What is the difference between Azure DevOps Services and Azure DevOps Server?

**In short: Cloud, run by Microsoft vs your own servers.**

- Services: always the latest version, no servers to run
- Server: you install and update it
- used when data must stay inside the company
- Old name: TFS

Services is the cloud version, run by Microsoft, always up to date. Server is installed on your own servers, and you update it. Companies choose Server when their code or data must stay inside their own network. Its old name is Team Foundation Server.
### 3. What is the difference between an access level and a permission?

**In short: Which features vs what you may do in them.**

- Access level: Stakeholder, Basic, Basic + Test Plans
- Permission: for example, push to main, delete a repo, approve a release
- Set by groups and security pages

The access level decides which features a user can use at all. A permission decides what they may do inside those features, such as push to main, or approve a deployment. Permissions are usually given to groups, not to single people.
### 4. A scenario question. Your team has 12 developers and 30 managers who only read work items. What do you pay for?

**In short: 7 Basic users.**

- 5 Basic users are free: pay for 7
- Managers can be Stakeholders: free
- Pipelines: more parallel jobs cost extra

The first 5 Basic users are free, so you pay for 7. The 30 managers can be Stakeholders, which is free. And if one pipeline job at a time is too slow, you can buy more parallel jobs.
### 5. When would you choose Azure DevOps over GitHub?

**In short: Rich planning, manual testing, enterprise control.**

- Boards with reports and processes
- Test Plans for manual testing
- Fine-grained permissions
- Server version for on-premises
- Often used together

When the team needs rich planning with boards and reports, manual test plans, fine-grained permissions, or a server inside their own network. And remember that many teams use both together.

<a id="video-2"></a>

## Video 2: Azure Boards, metrics and your first AI helper

### 6. What is the difference between an epic, a feature and a user story?

**In short: Size: months, weeks, days.**

- Epic: a large goal, split into features
- Feature: a part of the product, split into stories
- User story: one user need, fits in a sprint

It is mainly size. An epic is a large goal, split into features. A feature is a part of the product, split into user stories. And a user story is one thing a user needs, small enough to finish in one sprint.
### 7. What is the difference between an area path and an iteration path?

**In short: Where vs when.**

- Area: which part of the product or which team
- Iteration: which sprint
- Teams choose which areas and iterations they use

The area path is the where: which part of the product, or which team. The iteration path is the when: which sprint. Each team chooses which areas and iterations belong to it.
### 8. Why should an AI assistant ask before it changes something, like a work item?

**In short: A person stays responsible.**

- AI can misunderstand the request
- Approve each change, or limit what the tool may do
- Least privilege: only the access it needs

Because the AI can misunderstand the request, and a person is responsible for the result. So it asks before each change, and it gets only the access it needs. We call that least privilege. You see it again in video 6.
### 9. A scenario question. Your team needs a new field on user stories, such as Customer. The Agile process does not have it. What do you do?

**In short: Create an inherited process.**

- System processes can't be changed
- Inherited process: copy of Agile
- Add the field, then move the project to it

System processes can't be changed. So you create an inherited process from Agile, add the Customer field to the user story, and move the project to the new process.
### 10. What is a WIP limit, and why would a team use one?

**In short: A maximum number of cards in a column.**

- WIP: work in progress
- Stops a team from starting too much
- Finish work before starting new work

It is the largest number of cards a column should hold. It stops the team from starting too much at once, so work gets finished.
### 11. A scenario question. A manager asks: which code changed for this story? How do you show them?

**In short: Open the work item's Development section.**

- Commits and pull requests linked with #ID or in the PR
- Builds and deployments linked too
- Turn on: work items must be linked, as a branch policy

Open the story. Its Development section lists the linked branches, commits, pull requests and builds. To make sure this always works, use the branch policy that requires a linked work item on every pull request. You see that in video 3.
### 12. A scenario question. Your team releases every day, but every third release breaks something. Which metrics show this, and what would you improve first?

**In short: Change failure rate and time to recover.**

- Deployment frequency is high: speed is fine
- Change failure rate is about 33%: stability is poor
- Improve tests and quality gates first
- Then measure time to recover

Deployment frequency is high, so speed is fine. But the change failure rate is about 33 percent, so stability is poor. Improve the tests and quality gates in the pipeline first, and measure the time to recover, so the team fixes failures faster.

<a id="video-3"></a>

## Video 3: Azure Repos and source control strategy

### 13. A new developer asks: should I use Git Credential Manager, or make a personal access token?

**In short: Git Credential Manager, if you can.**

- GCM: Entra sign-in, nothing to copy, the token is short-lived
- PAT: for tools that can't sign in
- If you need a PAT: one organization, few scopes, short life

Git Credential Manager, if you can. You sign in with your Entra account, there is nothing to copy, and the token it keeps lasts only a short time. Use a PAT only for a tool that can't sign in by itself, and then give it one organization, few scopes and a short life.
### 14. A scenario question. Your team builds a web app and wants to ship every day. Which branching strategy do you suggest?

**In short: Trunk-based or GitHub flow.**

- Small changes, merged to main every day
- Short-lived branches with pull requests
- Feature flags hide unfinished work
- Not Git flow: too many long branches

Trunk-based development, or GitHub flow with short-lived branches. Small changes go into main every day through pull requests, and feature flags hide what is not finished. Git flow is too heavy here, because its long branches slow the team down.
### 15. How do you make sure no one pushes untested or unreviewed code to main?

**In short: Branch policies on main.**

- Minimum reviewers: someone else approves
- Build validation: the build must pass (video 4)
- Linked work items and resolved comments
- Only a few people may bypass policies

Turn on branch policies on main. A minimum number of reviewers, so someone else approves. Build validation, so the pipeline must pass. And linked work items and resolved comments. Then keep the permission to bypass policies for very few people.
### 16. What is the difference between a squash merge and a normal merge?

**In short: One commit, or all of them.**

- Merge: every commit, plus a merge commit
- Squash: the branch becomes one new commit
- Squash: a short, clean main
- Merge: full detail of the work

A normal merge keeps every commit of the branch and adds a merge commit. A squash merge turns the whole branch into one new commit on main. Squash keeps main short and clean. A normal merge keeps every step of the work.
### 17. A scenario question. A developer pushed a database password to main an hour ago. What do you do?

**In short: Rotate it first.**

- Change the password now: it is no longer secret
- Then remove it from history
- Check the logs for use of the old one
- Prevent it: secret scanning, a pre-commit hook

Change the password first. It has been on the server for an hour, so it is no longer a secret. Then remove it from history, check the logs for any use of the old password, and prevent the next one with secret scanning and a pre-commit hook.
### 18. A scenario question. A one-person team turns on the minimum reviewer policy. How can that person ever merge?

**In short: Allow requestors to approve their own changes.**

- A setting of the minimum reviewers policy
- Keeps the pull request and the other policies
- Turn it off when the team grows

The minimum reviewers policy has a setting: allow requestors to approve their own changes. The pull request and the other policies still apply. When the team grows, turn the setting off.

<a id="video-4"></a>

## Video 4: CI with Azure Pipelines: agents, tests and quality gates

### 19. Your team still uses classic pipelines. Why would you move to YAML?

**In short: Pipelines as code.**

- The pipeline is in the repository, next to the code
- Changes are reviewed in pull requests
- History, branches and templates
- Export classic to YAML, then clean up

Because the pipeline becomes code. It sits in the repository, next to the code it builds. Changes to it are reviewed in pull requests, and you get history, branches and templates. Start by exporting the classic pipeline to YAML, then clean it up.
### 20. What is a flaky test, and what do you do about it?

**In short: Passes and fails with no change.**

- Same code, sometimes green, sometimes red
- Causes: time, order, shared data, the network
- Azure Pipelines can detect and mark flaky tests
- Fix it or quarantine it, never ignore it

A flaky test passes and fails with no change to the code. Common causes are time, the order of tests, shared data, and the network. Azure Pipelines can detect flaky tests and mark them. Then fix the test, or quarantine it while you fix it. Never just ignore red builds, or soon nobody trusts the pipeline.
### 21. Your pull request build fails, and you are sure your change is fine. What do you do?

**In short: Read the log before you re-run.**

- Open the failed step and read its log
- A test failed: reproduce it locally
- Agent or network problem: Re-queue
- Never bypass the policy to merge

Read the log first. Open the failed step and see what it says. If a test failed, run it on your computer and fix it. If the problem was outside your code, like the network, re-queue the build. And never bypass the policy to get your change in.
### 22. When would you use a self-hosted agent instead of a Microsoft-hosted one?

**In short: When you need what the hosted one can't give.**

- Private network access, special tools or hardware
- Faster builds with caches kept
- Hosted: no upkeep, clean every time
- Self-hosted: you patch and secure it

Use a self-hosted agent when you need something a hosted agent can't give: access to your private network, special tools or hardware, or faster builds with caches kept between runs. Otherwise use Microsoft-hosted agents: no upkeep, and clean every time.
### 23. How do you make sure a failing test never reaches main?

**In short: Build validation on main.**

- A required build validation policy on main
- The build runs the tests and publishes results
- A failure blocks completing the pull request
- Expire the build when main changes

Add a required build validation policy on main. The build runs the tests, so a failing test fails the build, and the pull request can't be completed. Set the build to expire when main changes, so it is never out of date.

<a id="video-5"></a>

## Video 5: Advanced YAML and reusable pipelines

### 24. What is the difference between dollar round brackets, dollar double curly brackets, and dollar square brackets?

**In short: When the value is worked out.**

- ${{ }}: compile time, when the file is read
- $(var): just before each task runs
- $[ ]: at run time, e.g. from an earlier stage
- Templates and conditions on parameters: ${{ }}

It is about when the value is worked out. Curly brackets: at compile time, when the file is read, so it can change the shape of the pipeline, like which steps exist. Round brackets: just before each task runs. Square brackets: at run time, for example from the output of an earlier stage.
### 25. One stage works out a version number. How does a later stage use it?

**In short: An output variable.**

- Set it with isOutput=true in a named step
- Later stage: stageDependencies.Stage.Job.outputs['step.name']
- Read it with $[ ] in the stage's variables
- dependsOn the stage that sets it

With an output variable. A named step sets it with is output equals true. The later stage depends on that stage, and reads it with a runtime expression: stage dependencies, the stage, the job, outputs, step dot name.
### 26. Ten pipelines have the same twenty build steps, copied. How would you improve this?

**In short: A shared template.**

- Move the steps into a step template
- Parameters for what differs
- Keep it in a shared repository, with versions
- extends + Required template check to enforce it

Move the steps into one template, with parameters for what is different between pipelines. Keep it in a shared repository, and use a tag or branch so a change does not break everyone at once. If every pipeline must use it, use extends with a required template check.
### 27. How do you run a stage only for main, and only if the build passed?

**In short: A stage condition.**

- condition: and(succeeded(), eq(variables['Build.SourceBranch'], 'refs/heads/main'))
- dependsOn the build stage
- Pull requests show it as skipped

With a stage condition. And, succeeded, and Build dot SourceBranch equals refs slash heads slash main. Make the stage depend on the build stage. In a pull request, it shows as skipped.
### 28. A new pipeline stops with: this pipeline needs permission to access a resource. Why?

**In short: Protected resources.**

- Variable groups, service connections, environments, pools
- A pipeline must be allowed to use them
- Permit once, or set Pipeline permissions
- Keeps a new pipeline from reading secrets

Variable groups, service connections, environments and agent pools are protected resources. A pipeline must be allowed to use them. Somebody who owns the resource permits it once, or sets the pipeline permissions. This stops any new pipeline from reading your secrets.

<a id="video-6"></a>

## Video 6: Identities, secrets and secretless sign-in

### 29. What is the difference between a service principal and a managed identity?

**In short: Who looks after the identity.**

- Service principal: you register the app, you manage its credentials
- Managed identity: Azure creates it, no secret to handle
- System-assigned lives and dies with one resource
- User-assigned is shared and lives on its own

Both are identities for apps. With a service principal, you register the app and you look after how it signs in. A managed identity is created by Azure, with no secret for you to handle. System-assigned lives and dies with one resource. User-assigned lives on its own and can be shared.
### 30. Your service connections use client secrets. Why would you move to workload identity federation?

**In short: No secret to leak or expire.**

- Nothing stored: no secret in Azure DevOps
- Nothing to rotate, nothing expires on a Friday night
- Tokens are short-lived and for one connection
- Convert existing connections in place

Because there is no secret. Nothing is stored in Azure DevOps that could leak. Nothing expires and breaks your pipeline at night, and nobody has to rotate it. The tokens live for minutes, and only for one connection. And you can convert an existing connection in place.
### 31. A secret was found in a pipeline log. What do you do?

**In short: Rotate first, then fix the cause.**

- Rotate or revoke the secret at once
- Delete the run's logs if you can
- Find how it escaped: print, base64, debug output
- Move to Key Vault and federation
- protect with checks

First, rotate or revoke the secret, right away. Hiding the log is not enough: you must assume someone has it. Then delete the logs if you can, and find out how it escaped. Then fix the cause: secrets in Key Vault, sign-in with federation, no printing, and checks on the resources.
### 32. How do you keep secrets out of your repository and your pipelines?

**In short: Store them where they belong.**

- Key Vault, linked to a variable group or read by a task
- Sign in with workload identity federation
- Map secrets only to the steps that need them
- Secret scanning on pushes (video 10)

Keep secrets in Key Vault, and read them with a task or a linked variable group. Sign in to Azure with workload identity federation, so there is no secret to store at all. Map secrets only to the steps that need them. And turn on secret scanning, so a secret that is pushed by mistake is caught. That is video 10.
### 33. How do you stop any pipeline from using your production service connection?

**In short: Protected resources.**

- Pipeline permissions: only named pipelines
- Approvals and checks: a person approves
- Branch control: only from main
- User permissions: who can manage it

A service connection is a protected resource. Its pipeline permissions say which pipelines may use it. Approvals and checks can make a person approve each use, or allow only runs from main, with branch control. And user permissions say who can change the connection itself.

<a id="video-7"></a>

## Video 7: Packages: Azure Artifacts and GitHub Packages

### 34. Why would you use upstream sources in Azure Artifacts?

**In short: One feed for everything.**

- One source for your packages and public ones
- Saved copies: builds work if a package is removed
- Control and scan what comes in
- Faster, repeatable restores

With upstream sources, your apps use one feed for both your own packages and public ones. The feed keeps a copy of every public package you use. So a build works the same next year, even if the package is removed from the public site. And you control what comes in.
### 35. How do you version packages, and what happens if you publish the same version twice?

**In short: Semantic versions, never reused.**

- MAJOR.MINOR.PATCH: breaking, feature, fix
- Prerelease labels for testing
- The feed refuses a version that exists: 409
- Let the pipeline set the version, not the developer by hand

Use semantic versions: major for breaking changes, minor for features, patch for fixes, and a label for prereleases. The feed refuses a version that already exists, with a 409 error, even after a delete. So the pipeline should set the version, every time.
### 36. A pipeline in another project cannot restore a package from your feed. What do you check?

**In short: Identity, view, version.**

- That project's Build Service needs Feed Reader
- NuGetAuthenticate@1 runs before the restore
- The version is in the view it restores from
- The feed URL names the right project and feed

First, that project's build identity needs at least Feed Reader on the feed. Second, NuGet Authenticate runs before the restore. Third, the version is promoted to the view it restores from. And fourth, the feed address names the right project and feed.
### 37. When would you choose Azure Artifacts, and when GitHub Packages?

**In short: Follow the code.**

- Code and pipelines in Azure DevOps: Azure Artifacts
- Code and Actions in GitHub: GitHub Packages
- Azure Artifacts: views and upstream sources
- GitHub Packages: tied to repos, ghcr.io for containers

Follow the code. If your code and pipelines are in Azure DevOps, use Azure Artifacts. If they are in GitHub, use GitHub Packages. Azure Artifacts has views and upstream sources. GitHub Packages is tied to repositories, and its container registry is often used for images.
### 38. What is the difference between a pipeline artifact and a package?

**In short: Files for a run, code for teams.**

- Pipeline artifact: files from one run
- Used by later stages and deployments
- Package: a name and a version, in a feed
- Used by other apps, with a PackageReference

A pipeline artifact is the files from one run, like a built app. Later stages and deployments use it. A package has a name and a version, and lives in a feed. Other apps use it, by asking for that version.

<a id="video-8"></a>

## Video 8: CD, infrastructure as code and deployment strategies

### 39. Why use infrastructure as code, instead of creating resources in the portal?

**In short: Repeatable, reviewed, no drift.**

- The same file makes dev and prod
- Reviewed in a pull request, with history
- Desired state: re-run to fix drift
- what-if shows changes before they happen
- Easy to delete and create again

Infrastructure as code makes every environment the same, because one file makes them all. Changes are reviewed in a pull request, and Git keeps the history. If someone changes a resource by hand, running the file again puts it back. That is called fixing drift. And what-if shows the changes before they happen.

### 40. Where do you put a manual approval in a YAML pipeline?

**In short: On the environment.**

- Approvals and checks belong to the environment
- Not in the YAML file
- A pull request cannot remove them
- The deployment job names the environment

On the environment, not in the YAML. The deployment job names the environment, and every run that deploys there must pass its checks. Because the checks are not in the file, a pull request cannot remove them.

### 41. What is the difference between deploying and releasing a feature?

**In short: Deploy the code, release the feature.**

- Deploy: the new code is on the servers
- Release: users can use it
- Feature flags separate the two
- Turn off in seconds, with no rollback
- Remove old flags when done

Deploying puts the code on the servers. Releasing lets users use it. With a feature flag, you deploy the code turned off, and release it later by turning the flag on. If it goes wrong, you turn it off in seconds, with no rollback. And remove old flags when you are done with them.

### 42. What is the difference between blue-green and canary deployments?

**In short: All at once, or a few first.**

- Blue-green: two copies, switch all traffic
- Roll back by switching back
- Canary: a small share of users first
- Watch, then increase step by step

Blue-green keeps two full copies, and switches all traffic at once. You roll back by switching back. Canary sends a small share of users to the new version first. If the numbers look good, you increase it, step by step.

### 43. A release to prod is bad. How do you roll back?

**In short: Redeploy the last good artifact.**

- Turn off the feature flag, if there is one
- Or rerun the prod stage of the last good run
- With slots: swap back
- Then fix forward through a pull request

First, if the change is behind a feature flag, turn it off. If not, redeploy the last good artifact: rerun the prod stage of the last good run. With deployment slots, swap back. Then fix the problem through a normal pull request.

### 44. What is the difference between continuous delivery and continuous deployment?

**In short: Who presses the button.**

- Continuous delivery: every change can go to prod
- A person approves the last step
- Continuous deployment: every good change goes to prod
- No person in the way, so tests and checks must be strong

With continuous delivery, every change is ready for prod, but a person approves the last step, like Alice did. With continuous deployment, every change that passes the checks goes to prod by itself. That needs strong tests and checks, because nobody looks first.

<a id="video-9"></a>

## Video 9: GitHub Actions and Azure DevOps together

### 45. How do you share the same steps between many workflows in GitHub Actions?

**In short: Reusable workflows and composite actions.**

- Reusable workflow: whole jobs, on: workflow_call
- Called with uses: at the job level
- Composite action: a few steps, used like any action
- Both are like templates in Azure Pipelines

There are two ways. A reusable workflow shares whole jobs. Its trigger is workflow call, and you call it with uses, at the job level. A composite action shares a few steps, and you use it like any other action. Both are like templates in Azure Pipelines.

### 46. How can GitHub Actions deploy to Azure without storing a secret?

**In short: A federated credential.**

- Give the job permission id-token: write
- Entra trusts GitHub's tokens for one exact subject
- The subject names the repo and environment or branch
- azure/login swaps the token for an Azure token
- Nothing to leak, nothing to rotate

With OpenID Connect. The job gets id token write. In Microsoft Entra, a federated credential trusts GitHub's tokens, but only for one exact subject, like this repo and the environment dev. Azure login swaps GitHub's token for an Azure token. There is no password to leak, and nothing to rotate.

### 47. What is the difference between branch protection rules and rulesets in GitHub?

**In short: Rulesets are the newer, wider way.**

- Both protect branches: pull requests, checks, no force push
- Rulesets also cover tags and many repos
- Rulesets can be turned off without deleting them
- A clear bypass list
- Several rulesets can apply at once

Both protect a branch: require pull requests and checks, and block force pushes. Rulesets are newer and wider. They also cover tags, and many repos at once. You can turn one off without deleting it. They have a clear bypass list, and several rulesets can apply together.

### 48. How do you link GitHub commits and pull requests to Azure Boards work items?

**In short: The Azure Boards app and AB#.**

- Install the Azure Boards app on chosen repos
- Add the GitHub connection in Project settings
- Write AB# and the ID in a commit or PR
- Fixes AB# moves the item to done
- Links show on the work item and in GitHub

Install the Azure Boards app on the GitHub repos you need, and add the GitHub connection in the project settings. Then write AB hash and the work item ID in a commit message or a pull request. Fixes AB hash moves the item to done when the pull request is merged.

### 49. Your code is in GitHub. Do you use GitHub Actions or Azure Pipelines?

**In short: It depends on the team.**

- Actions: close to the code, huge Marketplace, simple
- Pipelines: environments with many checks, Test Plans, classic releases
- Both: OIDC to Azure, YAML, templates, approvals
- Both report checks to GitHub
- Many teams mix them while they move

Both work well. GitHub Actions is close to the code, simple, and has a huge Marketplace. Azure Pipelines has richer checks on environments, Test Plans, and supports old classic releases. Both use YAML, templates, approvals and OpenID Connect to Azure, and both report checks to GitHub. Many teams use both while they move from one to the other.

### 50. A step must use a secret. How do you make sure it does not show in the log?

**In short: Masking, and least exposure.**

- Secrets from the secrets store are masked
- Values read at run time: echo ::add-mask::
- Pass secrets as environment variables, not arguments
- Give them only to the job that needs them
- Prefer OIDC, so there is no secret at all

Secrets from GitHub's secret store are masked for you. A value you read while the job runs, like Alice's key from Key Vault, you mask yourself with add mask. Pass secrets as environment variables, not command arguments, and give them only to the job that needs them. Best of all, use OpenID Connect, so there is no secret.

<a id="video-10"></a>

## Video 10: Security and compliance

### 51. What is the difference between Dependabot alerts, security updates and version updates?

**In short: Tell, fix, keep current.**

- Alerts: a package has a known problem
- Security updates: a PR with the first fixed version
- Version updates: newer versions on a schedule
- Set in dependabot.yml
- The pull request still runs your tests

Alerts tell you that a package you use has a known problem. Security updates open a pull request with the first fixed version. Version updates keep every package current on a schedule, set in dependabot dot yml. Every one of these pull requests still runs your build and tests before you merge.

### 52. What is the difference between SAST and SCA?

**In short: Your code, or other people's code.**

- SAST: static analysis of your own code
- Finds bugs like SQL injection and path traversal
- SCA: software composition analysis of your packages
- Finds packages with known problems
- DAST tests the running app from outside

SAST, static application security testing, reads your own code without running it, and finds bugs like SQL injection or path traversal. CodeQL is SAST. SCA, software composition analysis, checks the packages you use for known problems. Dependabot is SCA. And DAST tests the running app from outside, like an attacker would.

### 53. Someone pushed a real API key to a public repo. What do you do?

**In short: Revoke first.**

- Revoke or rotate the key at once
- Then remove it from the code and history
- Check who used it, and when
- Turn on push protection
- Use managed identities or Key Vault

Revoke or rotate the key at once. Treat it as stolen: public repos are scanned by attackers within minutes. Then remove it from the code and the history, and check the logs for misuse. To stop it happening again, turn on push protection, and use managed identities or Key Vault instead of keys.

### 54. Where would you add security checks in a CI/CD pipeline?

**In short: Everywhere, as early as possible.**

- Developer PC: IDE warnings, restore audits, pre-commit hooks
- Push: secret push protection
- Pull request: CodeQL, dependency review, required checks
- Build: dependency and container scanning
- Deploy and run: approvals, Defender for Cloud, monitoring

Everywhere, but as early as possible. On the developer's PC: warnings and package audits. On push: secret push protection. On the pull request: CodeQL and dependency review, as required checks. In the build: dependency and container scanning. And after deployment: approvals, Defender for Cloud, and monitoring.

### 55. What do CVE, CVSS and CWE mean?

**In short: Names and scores for problems.**

- CVE: one known problem in one product
- GHSA: GitHub's ID for an advisory
- CVSS: a score from 0 to 10, with the details
- CWE: a kind of weakness, like path traversal
- Fix by severity, and by how reachable it is

A CVE is the ID of one known problem in one product. GitHub uses GHSA IDs for its advisories. CVSS is a score from 0 to 10 that shows how bad it is, like 7.5 for our Newtonsoft alert. And a CWE is a kind of weakness, like CWE 22 for path traversal. Fix the most severe, most reachable problems first.

<a id="video-11"></a>

## Video 11: Monitoring with Application Insights and KQL

### 56. Why would a team use OpenTelemetry instead of a tool's own SDK?

**In short: One standard, many tools.**

- An open standard for traces, metrics and logs
- The same code works with many monitoring tools
- No lock-in: change the tool, keep the code
- Azure Monitor's own distro is built on it
- Libraries add their own telemetry

OpenTelemetry is an open standard for traces, metrics and logs. The same code works with many monitoring tools, so you can change the tool and keep the code. Azure Monitor's own distro is built on OpenTelemetry. And many libraries already add their own telemetry, like the HTTP client in OrderApp.

### 57. Users say the app is slow. How do you find out why?

**In short: Measure, then follow one call.**

- Performance: which operation is slow, and how often
- Look at the 95th percentile, not only the average
- Open a slow sample: the end-to-end transaction
- Find the slow part: a dependency, or the app itself
- Then fix it, and check the numbers again

Start in Performance, to find which operation is slow, and how often. Look at the 95th percentile, not only the average, because the average hides slow calls. Open a slow sample, and read the end-to-end transaction. It shows if the time is spent in a dependency, like a database, or in the app itself. Fix that part, then check the numbers again.

### 58. Write a KQL query that shows the five slowest operations in the last day.

**In short: where, summarize, top.**

- requests
- | where timestamp > ago(1d)
- | summarize avg(duration), count() by name
- | top 5 by avg_duration desc
- percentile(duration, 95) shows the slow tail

Start with the requests table. Where timestamp is greater than ago(1d). Summarize the average duration and the count, by name. Then top 5 by avg_duration, descending. Add percentile(duration, 95) to see the slow tail that the average hides.

### 59. What makes a good alert?

**In short: Act on it, or delete it.**

- Every alert needs an action
- Alert on what users feel: errors and slow calls
- Use the right severity, and an action group
- Link it to a runbook or a work item
- Review noisy alerts, and fix or remove them

A good alert is one that somebody must act on. Alert on what users feel, like errors and slow calls, not on every small number. Give it the right severity and an action group, so the right people are told. Link it to a runbook or a work item. And review noisy alerts often: fix them, or remove them.

### 60. When would you use a metric alert, and when a log alert?

**In short: Fast numbers, or detailed questions.**

- Metric alert: a number over a threshold
- Near real time, and cheaper
- Log alert: a KQL query on a schedule
- Any question you can write in KQL
- Start with metrics, add log alerts for the rest

A metric alert watches a number, like CPU or the error count. It is near real time, and cheaper. A log alert runs a KQL query on a schedule. It can answer any question you can write in KQL, like slow calls to one endpoint. Start with metric alerts, and add log alerts for the questions metrics cannot answer.

### 61. What is the difference between monitoring and observability?

**In short: Known questions, or new ones.**

- Monitoring: watch for problems you know about
- Observability: answer questions you did not plan for
- Needs rich telemetry: logs, metrics and traces
- Traces and KQL let you ask new questions
- SLIs and SLOs set the target

Monitoring watches for problems you already know about, like high CPU. Observability means you can answer new questions, ones you did not plan for, from the data the app sends. That needs rich telemetry: logs, metrics and traces. Service level indicators and objectives set the target, for example: 99 percent of receipts in under one second.

<a id="video-12"></a>

## Video 12: Agentic DevOps and the exam recap

### 62. What is the difference between an AI assistant and an AI agent?

**In short: An agent does the steps itself.**

- Assistant: you ask, it answers, you do the work
- Agent: you give it a goal, and it does the steps
- It plans, uses tools, checks the result, and tries again
- A person sets the rules and approves the result

An assistant answers a question, and then you do the work. An agent gets a goal and works in a loop: it reads the context, plans the next step, acts with a tool, checks the result, and repeats until it is done. In the video, Copilot in agent mode read bug 16, changed the code, ran the tests and opened a pull request. A common mistake is to think an agent needs no person: a person still sets the rules and approves the result.
### 63. What does an AI agent need before it works on your repository?

**In short: Instructions, skills, permissions, guard rails and branch rules.**

- Instructions: how this project builds, tests and names things
- Skills: extra knowledge for one kind of task
- Permissions: what it may do alone, and what needs a yes
- Guard rails: required checks it cannot skip
- Branch rules: its own branch and a pull request

Treat an agent like a very fast new team member who does not know the project. In the video, `.github/copilot-instructions.md` says how to build and test, that every bug fix needs a test, and which files it must not touch. Manual permissions make it ask before each command and tool call, and the ruleset on `main` makes its change go through a pull request with the required build. A common mistake is to give an agent a token with write access to everything.
### 64. What is an MCP server, and why limit its tools?

**In short: A set of tools an agent can call. Fewer tools, less risk.**

- MCP: Model Context Protocol, an open standard
- An MCP server gives an agent tools, such as "read a work item"
- Azure DevOps MCP server: work items, repos, pipelines
- GitHub MCP server: branches, files, pull requests
- Turn on only the toolsets the task needs

The Model Context Protocol is an open standard that lets an AI agent call tools. In the video, `X-MCP-Toolsets` turned on only the work item tools of the Azure DevOps server, and only the repository and pull request tools of the GitHub server. Fewer tools means the agent picks the right one more often, and can do less damage. A common mistake is to turn on every toolset "just in case".
### 65. When would you use the Copilot coding agent, and when agent mode in your editor?

**In short: Cloud and asynchronous, or local and interactive.**

- Coding agent: works in the cloud, on a GitHub Actions computer
- Start it from an issue, a work item in Boards, or chat
- It opens a draft pull request; needs a paid Copilot plan
- Agent mode: works in VS Code, on your computer, while you watch
- Works on the free plan, with MCP servers

The Copilot coding agent works on its own in the cloud. You assign it an issue, or send it a work item from Azure Boards, and later you review its draft pull request; `copilot-setup-steps.yml` prepares its computer, and its session log shows every step. Agent mode works in your editor while you watch, and you allow each step. In the video, Boards answered "Forbidden" because the account had the free plan, so agent mode with MCP servers did the same fix. A common mistake is to skip the review because "the agent ran the tests".
### 66. An agent's pull request breaks production. Who is responsible?

**In short: The people who approved and merged it.**

- An agent is a tool, not a team member with duties
- The reviewer who merged it owns the change
- Treat agent code like any other code
- The pull request, checks and audit log show what happened

An agent is a tool. The person who reviewed and merged the change owns it, just like code from a new team member. So agent code gets the same required checks and the same review: does it fix the bug and only the bug, is there a good test, did it touch files it should not, did it add secrets, packages or permissions? A common mistake is to trust a pull request because the checks are green.
### 67. How do you stop an AI agent from doing damage?

**In short: Limit what it can do, and check what it did.**

- Least privilege: only the tools and access it needs
- Its own branch and a pull request, never a push to main
- Required checks and a human review before merge
- Instructions say what it must not touch
- Logs and audit trails show every step

Give an agent only the tools and access the task needs, and read-only access where you can. It works on its own branch and opens a pull request; required checks and a person review it. Instructions list the files it must not change, such as workflows and infrastructure. Secrets stay in Key Vault, never in a prompt. And logs show every step, so you can see what went wrong. A common mistake is to give the agent a personal access token with full access.

---

More interview revision from the [@Ajdcode](https://www.youtube.com/@Ajdcode) channel: Git, Design Patterns in C# and SOLID in C#. Links are in the [README](README.md#more-interview-revision).

