# Lab 4: Build and test every change

Video 4: CI with Azure Pipelines: agents, tests and quality gates. Free (it uses the free hosted minutes). About 40
minutes.

You need: your project from lab 3, with the OrderApp code in `main` and branch policies on `main`. Your
organization needs the free Microsoft-hosted parallel job: Organization settings, **Parallel jobs** should show
1,800 minutes for Microsoft-hosted (private projects). If it shows 0, request the free grant at
https://aka.ms/azpipelines-parallelism-request (it can take a few days).

## Tasks

1. Add `azure-pipelines.yml` to your repository on a branch, and create the pipeline from it.
2. Run it. See it green, with the test results and the code coverage.
3. On `main`, add a required **Build validation** policy that runs the pipeline.
4. Complete the pull request with the pipeline file.
5. In a new pull request, break a test on purpose. See the pull request blocked.
6. Read the failure, fix it, and complete the pull request.

**Optional:** set up a self-hosted agent on your own PC.

## Steps

### 1. The pipeline file

Copy `code/OrderApp/azure-pipelines.yml` of this repository into the root of your repository:

```cmd
git switch -c feature/ci
copy <this-repo>\code\OrderApp\azure-pipelines.yml .
git add azure-pipelines.yml
git commit -m "Add the CI pipeline, work item #<your story>"
git push -u origin feature/ci
```

The file:

```yaml
trigger:
  branches:
    include:
      - main

pool:
  vmImage: ubuntu-latest

variables:
  buildConfiguration: Release

steps:
  - task: UseDotNet@2
    displayName: Use .NET 10
    inputs:
      version: 10.x

  - script: dotnet build OrderApp.slnx -c $(buildConfiguration)
    displayName: Build

  - task: DotNetCoreCLI@2
    displayName: Test
    inputs:
      command: test
      projects: OrderApp.slnx
      arguments: -c $(buildConfiguration) --no-build --collect "Code Coverage;Format=cobertura"
      publishTestResults: true

  - task: PublishCodeCoverageResults@2
    displayName: Publish code coverage
    condition: succeededOrFailed()
    inputs:
      summaryFileLocation: $(Agent.TempDirectory)/**/*.cobertura.xml

  - pwsh: |
      $file = Get-ChildItem '$(Agent.TempDirectory)' -Recurse -Filter *.cobertura.xml | Select-Object -First 1
      $rate = [math]::Round([double]([xml](Get-Content $file.FullName)).coverage.'line-rate' * 100, 1)
      Write-Host "Line coverage: $rate %"
      if ($rate -lt 80) {
        Write-Host "##vso[task.logissue type=error]Line coverage is $rate %, below 80 %."
        exit 1
      }
    displayName: Coverage gate (80 %)
```

### 2. Create the pipeline and run it

Pipelines, **Create Pipeline**, **Azure Repos Git**, your repository, **Existing Azure Pipelines YAML file**.
Branch: `feature/ci`. Path: `/azure-pipelines.yml`. **Continue**, then **Run**.

**Expected:** after about a minute, the run is green. The summary shows **100% passed** and the coverage. The
**Tests** tab shows 2 tests, and **Code Coverage** shows the lines covered. The log of the step **Coverage gate**
says `Line coverage: 100 %`.

### 3. Build validation on main

Project settings, Repositories, your repository, Policies, `main`. Under **Build Validation**, click **+**:

- Build pipeline: your pipeline.
- Trigger: **Automatic**.
- Policy requirement: **Required**.
- Build expiration: **Immediately when main is updated**.
- Display name: `CI build`. **Save**.

### 4. Complete the pipeline's pull request

Open a pull request from `feature/ci` into `main`, linked to your story.

**Expected:** the checks show **CI build succeeded**. Approve and complete it.

### 5. Break a test on purpose

```cmd
git switch main
git pull
git switch -c feature/tidy-discount
```

In `src/OrderApp.Discounts/Discount.cs`, change `0.9m` to `0.8m`. Commit, push, and open a pull request.

**Expected:** **1 of 3 required checks failed**, **CI build failed**, and no **Complete** button. In the run, the
**Tests** tab shows `Total_of_100_is_90` failed with `expected: 90` and `actual: 80.0`.

### 6. Fix it

Run the tests on your computer first:

```cmd
dotnet test
```

It fails the same way. Change `0.8m` back to `0.9m`, run `dotnet test` again (both pass), commit and push.

**Expected:** the pull request builds again, every check is green, and you can complete it.

### Optional: a self-hosted agent

Project settings, **Agent pools**, **Default**, **New agent**. Follow the steps for Windows: download the agent,
unzip it into `C:\agent`, run `.\config.cmd`. When it asks for the authentication type, enter `AAD` and sign in
with the code it shows (no token needed). Accept the pool `Default`. Then start it with `.\run.cmd`.

To run your pipeline on it, change the pool in a copy of the file:

```yaml
pool:
  name: Default
  demands:
    - Agent.OS -equals Windows_NT
```

Your agent needs the .NET 10 SDK installed. When you are done, stop it with Ctrl+C, and remove it with
`.\config.cmd remove`.

## Check yourself

- The first run shows 100% passed and the code coverage.
- `main` has a required **CI build** policy.
- The broken pull request has no **Complete** button, and its Tests tab shows expected 90 and actual 80.
- After the fix, every check is green and the pull request is completed.

## Solutions and common problems

- **"No hosted parallelism has been purchased or granted".** Your organization has no free hosted job yet.
  Request it (see the top of this lab), or use a self-hosted agent while you wait.
- **The pull request did not start a build.** The pr trigger in YAML does nothing for Azure Repos. Check the
  **Build Validation** policy on `main`, and that it is **Automatic**.
- **The coverage step finds no file.** The test step needs `--collect "Code Coverage;Format=cobertura"`, and the
  file is written under `$(Agent.TempDirectory)`.
- **The run waits in the queue.** Another run uses your one free job. Wait for it, or cancel it.
- **The coverage report also lists the test file.** That is normal with these settings. Teams usually leave test
  projects out with a `.runsettings` file.
