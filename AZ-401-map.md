# AZ-401 map

**AZ-401: Designing and Implementing Microsoft Agentic DevOps Solutions** is the exam for the
**Microsoft Certified: Agentic DevOps Engineer Expert** certification. It replaces AZ-400, which retires on
1 February 2027. To earn the certification you also need GH-300 (GitHub Copilot) or AZ-104 (Azure Administrator).

Always check the latest study guide on Microsoft Learn before you book the exam: the skill areas and their weights
can change, especially while an exam is new.

Back to the [README](README.md).

## The five skill areas

| Skill area | Weight | Where the series covers it |
| --- | :---: | --- |
| Design and implement processes and communications | 15-20% | Video 1 (organizations, access), video 2 (Boards, sprints, queries, dashboards, lead and cycle time, wiki, an AI helper), video 12 |
| Design and implement a source control strategy | 10-15% | Video 3 (branches, pull requests, branch policies, merge types), video 9 (GitHub) |
| Design and implement build and release pipelines | 35-40% | Video 4 (CI, agents, tests, coverage), video 5 (templates, variables, stages, matrix, caching), video 7 (packages and versions), video 8 (CD, infrastructure as code, deployment strategies), video 9 (GitHub Actions) |
| Develop a security and compliance plan | 15-20% | Video 6 (identities, service connections, workload identity federation, Key Vault, pipeline tokens), video 10 (scanning, policies) |
| Implement an instrumentation strategy | 15-20% | Video 2 (flow metrics), video 4 (pipeline health), video 11 (Application Insights, KQL, alerts) |

AI (GitHub Copilot, MCP servers and agents) appears in every area except security and compliance. In the series it
starts in video 2 and comes back in videos 5, 6 and 12.

## Topic by topic

| Topic | Video | Lab |
| --- | :---: | --- |
| Azure DevOps Services and Server; organization, project, team | 1 | [01](labs/01-setup.md) |
| Access levels and permissions; free tier; parallel jobs | 1 | [01](labs/01-setup.md) |
| Agile process: epics, features, stories, tasks, bugs | 2 | [02](labs/02-boards.md) |
| Sprints, capacity, queries, dashboards, burndown | 2 | [02](labs/02-boards.md) |
| Lead time and cycle time | 2 | [02](labs/02-boards.md) |
| Wiki and Mermaid diagrams | 2 | [02](labs/02-boards.md) |
| An AI helper through the Azure DevOps MCP server | 2 | [02](labs/02-boards.md) |
| Branching strategy, pull requests, branch policies | 3 | [03](labs/03-repos.md) |
| Linking commits and pull requests to work items | 3 | [03](labs/03-repos.md) |
| YAML pipelines, triggers, Microsoft-hosted and self-hosted agents | 4 | [04](labs/04-pipelines.md) |
| Tests, code coverage, quality gates, build validation | 4 | [04](labs/04-pipelines.md) |
| Templates, parameters, variables, variable groups, expressions | 5 | [05](labs/05-yaml.md) |
| Stages, conditions, dependencies, output variables | 5 | [05](labs/05-yaml.md) |
| Schedules, matrix jobs, caching | 5 | [05](labs/05-yaml.md) |
| Service principals and managed identities | 6 | [06](labs/06-secrets.md) |
| Service connections with workload identity federation | 6 | [06](labs/06-secrets.md) |
| Secret variables, Key Vault, secure files | 6 | [06](labs/06-secrets.md) |
| System.AccessToken and job authorization scope | 6 | [06](labs/06-secrets.md) |
| Feeds, views, upstream sources, feed permissions | 7 | [07](labs/07-packages.md) |
| Semantic and calendar versioning | 7 | [07](labs/07-packages.md) |
| Pipeline artifacts and packages; GitHub Packages | 7 | [07](labs/07-packages.md) |
| Infrastructure as code with Bicep | 8 | [08](labs/08-deploy.md) |
| Multi-stage CD: environments, approvals and checks | 8 | [08](labs/08-deploy.md) |
| Feature flags with App Configuration | 8 | [08](labs/08-deploy.md) |
| Deployment strategies: blue-green, canary, slots; roll back | 8 | [08](labs/08-deploy.md) |
| GitHub Actions: workflows, reusable workflows, GITHUB_TOKEN permissions | 9 | [09](labs/09-github.md) |
| OpenID Connect from GitHub to Azure (no secret) | 9 | [09](labs/09-github.md) |
| Rulesets and required status checks | 9 | [09](labs/09-github.md) |
| Azure Boards with GitHub: AB# links; Azure Pipelines with GitHub code | 9 | [09](labs/09-github.md) |
| Shift left; dependency scanning with Dependabot | 10 | [10](labs/10-security.md) |
| Code scanning with CodeQL | 10 | [10](labs/10-security.md) |
| Secret scanning and push protection | 10 | [10](labs/10-security.md) |
| CVE, CVSS and CWE; GitHub Advanced Security for Azure DevOps | 10 | [10](labs/10-security.md) |
| Azure Monitor, Log Analytics and Application Insights | 11 | [11](labs/11-monitoring.md) |
| OpenTelemetry; requests, dependencies and traces | 11 | [11](labs/11-monitoring.md) |
| KQL queries and charts | 11 | [11](labs/11-monitoring.md) |
| Metric and log alerts, action groups; alerts that become work items | 11 | [11](labs/11-monitoring.md) |
| Agents: the agent loop, instructions, permissions and guard rails | 12 | [12](labs/12-agentic.md) |
| Azure DevOps and GitHub MCP servers | 12 | [12](labs/12-agentic.md) |
| Copilot agent mode and the Copilot coding agent | 12 | [12](labs/12-agentic.md) |
| GitHub Agentic Workflows and Azure SRE Agent (explained) | 12 | |
| Reviewing an agent's pull request | 12 | [12](labs/12-agentic.md) |
