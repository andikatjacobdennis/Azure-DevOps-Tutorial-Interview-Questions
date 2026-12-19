<h1 align="center">Azure DevOps Tutorial: Beginner to Advanced</h1>

<p align="center">
  <a href="https://www.youtube.com/@Ajdcode"><img alt="Watch on YouTube: @Ajdcode" src="https://img.shields.io/badge/Watch_on_YouTube-@Ajdcode-FF0000?style=for-the-badge&logo=youtube&logoColor=white"></a>
  <a href="Interview-Questions.md"><img alt="Interview questions with answers" src="https://img.shields.io/badge/Interview_questions-with_answers-0969da?style=for-the-badge"></a>
  <a href="AZ-401-map.md"><img alt="Mapped to AZ-401" src="https://img.shields.io/badge/Exam-AZ--401-5c2d91?style=for-the-badge"></a>
  <a href="labs"><img alt="A lab in every video" src="https://img.shields.io/badge/Labs-one_per_video-1a7f37?style=for-the-badge"></a>
</p>

<p align="center">
  <b>Learn Azure DevOps through one small .NET app and one developer, Alice:<br>
  plan the work, review the code, build, test, package, secure and deploy it, then answer the interview questions.</b>
</p>

## Who it is for

People who are new to Azure DevOps, and developers who are getting ready for a DevOps interview or the
**AZ-401** exam. Every video ends with a lab that you do in your own free accounts.

> [!NOTE]
> **Everything shown was done for real.** Every work item, pull request, pipeline run, error message and package
> in the videos came from a real Azure DevOps organization made for this series. The code here is the code at the
> end of each video, and its tests pass.

## What is in this repository

| | | |
| :---: | --- | --- |
| 🎬 | **[The videos](#the-videos)** | 12 short videos, each with chapters, subtitles and a cheat sheet |
| 🧪 | **[labs](labs)** | One lab per video: steps, expected results, check yourself, solutions |
| 🎯 | **[Interview-Questions.md](Interview-Questions.md)** | The questions asked in the videos, each with a short and a full answer |
| 🗺️ | **[AZ-401-map.md](AZ-401-map.md)** | Each AZ-401 skill area, and where the series covers it |
| 💻 | **[code](code)** | `OrderApp` and `Checkout`: the repos, pipelines and templates from the videos |

## The one story to remember

Everything happens to **one small app**, `OrderApp`. Its discount rules live in a library, `OrderApp.Discounts`:
an order of **100** costs **90**.

| Video | What happens | Azure DevOps idea |
| :---: | --- | --- |
| 1 | A free organization and the `OrderApp` project | organizations, projects, access levels |
| 2 | The story "Add a 10% discount", a sprint, a dashboard | Azure Boards, metrics, an AI helper |
| 3 | The discount goes in through a pull request | Azure Repos, branch policies |
| 4 | Every change is built and tested; a "clean-up" breaks a test | CI, tests, coverage, build validation |
| 5 | The build steps are written once and shared | templates, variables, stages, matrix, caching |
| 6 | A payment key is used, and never shown | service connections, workload identity federation, Key Vault |
| 7 | The discount rules become a package for another team | Azure Artifacts, views, versions |
| 8 | The app goes to dev, then to prod after an approval | Bicep, environments, approvals, feature flags, rollback |
| 9 | The code moves to GitHub; every change links back to Boards | GitHub Actions, OpenID Connect, rulesets, AB# links |
| 10 | Machines find an old package, a path bug and a pushed key | Dependabot, CodeQL, push protection, shift left |
| 11 | A slow request is found, an alert fires, and a bug is filed | Application Insights, KQL, alerts, OpenTelemetry |
| 12 | An AI agent fixes a bug, and a person reviews and merges it | agentic DevOps, MCP servers, Copilot, exam recap |

## The videos

| # | Video | Lab | Code |
| :---: | --- | --- | --- |
| 1 | Azure DevOps, the certification and your free lab | [01-setup](labs/01-setup.md) | |
| 2 | Azure Boards, metrics and your first AI helper | [02-boards](labs/02-boards.md) | |
| 3 | Azure Repos and source control strategy | [03-repos](labs/03-repos.md) | [OrderApp](code/OrderApp) |
| 4 | CI with Azure Pipelines: agents, tests and quality gates | [04-pipelines](labs/04-pipelines.md) | [azure-pipelines.yml](code/OrderApp/azure-pipelines.yml) |
| 5 | Advanced YAML and reusable pipelines | [05-yaml](labs/05-yaml.md) | [templates](code/OrderApp/templates), [nightly.yml](code/OrderApp/nightly.yml) |
| 6 | Identities, secrets and secretless sign-in | [06-secrets](labs/06-secrets.md) | [azure-pipelines.yml](code/OrderApp/azure-pipelines.yml) (Smoke stage) |
| 7 | Packages: Azure Artifacts and GitHub Packages | [07-packages](labs/07-packages.md) | [packages.yml](code/OrderApp/packages.yml), [Checkout](code/Checkout) |
| 8 | CD, infrastructure as code and deployment strategies | [08-deploy](labs/08-deploy.md) | [infra](code/OrderApp/infra), [deploy.yml](code/OrderApp/templates/deploy.yml) |
| 9 | GitHub Actions and Azure DevOps together | [09-github](labs/09-github.md) | [workflows](code/OrderApp-GitHub/.github/workflows), [OrderApp on GitHub](https://github.com/andikatjacobdennis/OrderApp) |
| 10 | Security and compliance | [10-security](labs/10-security.md) | [OrderApp-Security-Lab](https://github.com/andikatjacobdennis/OrderApp-Security-Lab) (problems planted on purpose) |
| 11 | Monitoring with Application Insights and KQL | [11-monitoring](labs/11-monitoring.md) | [shared.bicep](code/OrderApp/infra/shared.bicep), [traffic.ps1](code/OrderApp/tools/traffic.ps1) |
| 12 | Agentic DevOps and the exam recap | [12-agentic](labs/12-agentic.md) | [copilot-instructions.md](code/OrderApp-GitHub/.github/copilot-instructions.md), [mcp.json](code/OrderApp-GitHub/.vscode/mcp.json) |

Each video's YouTube description has the chapters, and links back here.

## Run the code

```powershell
cd code/OrderApp
dotnet test OrderApp.slnx
dotnet run --project src/OrderApp
```

Then open `http://localhost:5253/total?amount=100`: it returns `90.0`. You need the [.NET 10 SDK](https://dotnet.microsoft.com/download).

`code/Checkout` restores `OrderApp.Discounts` from an Azure Artifacts feed. To run it, publish the package to your
own feed first ([lab 7](labs/07-packages.md)) and change the feed address in `nuget.config`.

## What the labs cost

| Label | Meaning |
| --- | --- |
| **Free** | Azure DevOps free tier: 5 Basic users, 1,800 hosted pipeline minutes a month, 2 GiB of Artifacts |
| **Free within quota** | Free, as long as you stay inside the free amounts |
| **Optional, may cost money** | A few cents of Azure. Each such lab ends with clean-up steps |
| **Free, with clean-up** | Free Azure tiers (F1 web apps, free App Configuration). Delete the resource group at the end |
| **Free on a public repo** | GitHub Actions minutes and rulesets are free on public repositories |

<a id="more-interview-revision"></a>

## More interview revision from Ajdcode

- ▶ [Git Tutorial: Beginner to Advanced](https://www.youtube.com/playlist?list=PLadDtB2JhASQ), with the notes in [Git-Tutorial-Interview-Questions](https://github.com/andikatjacobdennis/Git-Tutorial-Interview-Questions)
- ▶ [Design Patterns in C#, all 23 patterns](https://www.youtube.com/playlist?list=PLOjjg95H4i1g), with the code in [CSharp-Design-Patterns](https://github.com/andikatjacobdennis/CSharp-Design-Patterns)
- ▶ [SOLID Principles in C#, all 5 principles](https://www.youtube.com/playlist?list=PLZ1Ge2ttG5Uw), with the code in [CSharp-SOLID-Principles](https://github.com/andikatjacobdennis/CSharp-SOLID-Principles)

---

Made by [@Ajdcode](https://www.youtube.com/@Ajdcode). MIT License.
