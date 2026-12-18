# Lab 5: Write the steps once

Video 5: Advanced YAML and reusable pipelines. Free (it uses the free hosted minutes from lab 4). About 40 minutes.

You need: your project from lab 4, with `azure-pipelines.yml` in `main` and a required **CI build** policy on
`main`.

## Tasks

1. Move the build and test steps into `templates/build-test.yml`, with parameters.
2. Add a variable group `orderapp-settings` with `majorMinor = 1.0`.
3. Turn CI into two stages: `Build`, then a `Report` stage that runs only on `main`.
4. Pass the version from `Build` to `Report` with an output variable.
5. Add a nightly pipeline with a schedule and a matrix, using the same template.
6. Run it and find the cache hit in a log.

## Steps

### 1. The template

On a new branch, create `templates/build-test.yml` (also in `code/OrderApp/templates/` of this repository):

```yaml
# The steps every OrderApp pipeline shares: build, test, coverage and the coverage gate.
parameters:
  - name: configuration
    type: string
    default: Release
  - name: coverageMin
    type: number
    default: 80

steps:
  - task: UseDotNet@2
    displayName: Use .NET 10
    inputs:
      version: 10.x

  - task: Cache@2
    displayName: Cache NuGet packages
    inputs:
      key: 'nuget | "$(Agent.OS)" | **/*.csproj'
      path: $(NUGET_PACKAGES)

  - script: dotnet build OrderApp.slnx -c ${{ parameters.configuration }}
    displayName: Build (${{ parameters.configuration }})

  - task: DotNetCoreCLI@2
    displayName: Test
    inputs:
      command: test
      projects: OrderApp.slnx
      arguments: -c ${{ parameters.configuration }} --no-build --collect "Code Coverage;Format=cobertura"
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
      if ($rate -lt ${{ parameters.coverageMin }}) {
        Write-Host "##vso[task.logissue type=error]Line coverage is $rate %, below ${{ parameters.coverageMin }} %."
        exit 1
      }
    displayName: Coverage gate (${{ parameters.coverageMin }} %)
```

### 2. The variable group

Pipelines, **Library**, **+ Variable group**. Name: `orderapp-settings`. Add the variable `majorMinor` with the
value `1.0`. **Save**.

### 3 and 4. Two stages and an output variable

Replace `azure-pipelines.yml` with:

```yaml
# CI for OrderApp: build and test with the shared template, then report the version.
trigger:
  branches:
    include:
      - main

parameters:
  - name: configuration
    displayName: Configuration
    type: string
    default: Release
    values:
      - Release
      - Debug

variables:
  - group: orderapp-settings
  - name: NUGET_PACKAGES
    value: $(Pipeline.Workspace)/.nuget/packages

pool:
  vmImage: ubuntu-latest

stages:
  - stage: Build
    jobs:
      - job: BuildAndTest
        steps:
          - template: templates/build-test.yml
            parameters:
              configuration: ${{ parameters.configuration }}
              coverageMin: 80

          - pwsh: |
              $version = "$(majorMinor).$(Build.BuildId)"
              Write-Host "Version: $version"
              Write-Host "##vso[task.setvariable variable=appVersion;isOutput=true]$version"
            name: setVersion
            displayName: Set the version

  - stage: Report
    dependsOn: Build
    condition: and(succeeded(), eq(variables['Build.SourceBranch'], 'refs/heads/main'))
    variables:
      appVersion: $[ stageDependencies.Build.BuildAndTest.outputs['setVersion.appVersion'] ]
    jobs:
      - job: Show
        steps:
          - checkout: none
          - script: echo "OrderApp $(appVersion) passed its tests on $(Build.SourceBranchName)"
            displayName: Show the version
```

Add `nightly.yml` (step 5) in the same commit, push, and open a pull request linked to a new story.

**Expected:** the pull request build stops with **This pipeline needs permission to access a resource**. Click
**View**, **Permit**, then **Permit** again. The build continues. When it is green, the **Report** stage shows
**Skipped due to conditions**, because the branch is not `main`.

Complete the pull request. **Expected:** the CI run on `main` runs both stages. The log of **Show the version**
says `OrderApp 1.0.<run id> passed its tests on main`.

### 5. The nightly pipeline

`nightly.yml`:

```yaml
# Nightly: build and test both configurations of main with the same template.
trigger: none
pr: none

schedules:
  - cron: '0 2 * * *'
    displayName: Every night at 02:00 UTC
    branches:
      include:
        - main
    always: false

variables:
  NUGET_PACKAGES: $(Pipeline.Workspace)/.nuget/packages

pool:
  vmImage: ubuntu-latest

jobs:
  - job: Test
    strategy:
      matrix:
        Debug:
          configuration: Debug
        Release:
          configuration: Release
    steps:
      - template: templates/build-test.yml
        parameters:
          configuration: $(configuration)
```

After the pull request is completed: Pipelines, **New pipeline**, **Azure Repos Git**, your repository, **Existing
Azure Pipelines YAML file**, branch `main`, path `/nightly.yml`. Then **Run**.

**Expected:** two jobs, **Test Debug** and **Test Release**. With the free plan they run one after another.

### 6. The cache hit

Open the run, the job **Test Release**, the step **Cache NuGet packages**.

**Expected:** `There is a cache hit`. The **Test Debug** job before it says `There is a cache miss`: it downloaded
the packages and saved them in its **Post-job: Cache NuGet packages** step.

## Check yourself

- CI and nightly both use `templates/build-test.yml`.
- A pull request run shows **Report** as skipped.
- The run on `main` prints your version.
- The second matrix job has a cache hit.

## Solutions and common problems

- **"This pipeline needs permission to access a resource".** A new variable group must be permitted once for each
  pipeline. Click **View**, then **Permit**. Or open the group in Library, **Pipeline permissions**, and add the
  pipeline.
- **A template expression error.** `${{ }}` is worked out when the file is read, so it can only use parameters and
  variables known then. `$(var)` is replaced just before a task runs. `$[ ]` must be the whole value of a variable
  or a condition.
- **The Report stage prints an empty version.** Check the address
  `stageDependencies.<stage>.<job>.outputs['<step name>.<variable>']`, that the step has `name: setVersion`, and
  that the line says `isOutput=true`.
- **Both matrix jobs say "cache miss".** A job saves the cache only when it succeeds. Check that the first job
  passed, and that both jobs use the same key. Run it again: now both say hit.
- **The nightly pipeline never runs by itself.** Schedules are in UTC, and `always: false` skips nights when `main`
  did not change. Check **Scheduled runs** in the pipeline's menu.
