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

## Topic by topic (videos 1 to 7)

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

Videos 8 to 12 are added here as they come out.
