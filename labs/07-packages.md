# Lab 7: Share code as a package

Video 7: Azure Artifacts and GitHub Packages. Free: Azure Artifacts gives each organization 2 GiB of storage.
About 40 minutes.

You need: your project from lab 6, with `src/OrderApp.Discounts` in the repo.

## Tasks

1. Create a feed called `orderapp`, scoped to your project.
2. Pack `OrderApp.Discounts` in a pipeline and push it to the feed.
3. Fix the permission error, if you get one.
4. Push the same version again, and read the error.
5. Promote 1.0.0 to the `Release` view.
6. Use the package from a second repo with a `PackageReference`.
7. Publish 1.0.1, promote it, and use it.

## Steps

### 1. A feed

Artifacts, **Create Feed**. Name `orderapp`, visibility **Members of your organization**, scope **Project**.
**Create**.

### 2. Pack and push

Add package details to `src/OrderApp.Discounts/OrderApp.Discounts.csproj`:

```xml
<PropertyGroup>
  <PackageId>OrderApp.Discounts</PackageId>
  <Authors>OrderApp team</Authors>
  <Description>The price rules for an OrderApp order.</Description>
</PropertyGroup>
```

Add `packages.yml` (change `<org>` and `<project>`), and create a pipeline from it:

```yaml
trigger: none
pr: none

parameters:
  - name: version
    displayName: Package version
    type: string
    default: 1.0.0

pool:
  vmImage: ubuntu-latest

variables:
  feedUrl: https://pkgs.dev.azure.com/<org>/<project>/_packaging/orderapp/nuget/v3/index.json

steps:
  - task: UseDotNet@2
    inputs:
      version: 10.x

  - script: >
      dotnet pack src/OrderApp.Discounts/OrderApp.Discounts.csproj -c Release
      -p:PackageVersion=${{ parameters.version }}
      -o $(Build.ArtifactStagingDirectory)/packages
    displayName: Pack OrderApp.Discounts ${{ parameters.version }}

  - task: PublishPipelineArtifact@1
    displayName: Keep the package with this run
    inputs:
      targetPath: $(Build.ArtifactStagingDirectory)/packages
      artifact: packages

  - task: NuGetAuthenticate@1

  - script: dotnet nuget push "$(Build.ArtifactStagingDirectory)/packages/*.nupkg" --source $(feedUrl) --api-key az
    displayName: Push to the orderapp feed
```

Run it with version `1.0.0`.

### 3. The permission error

If the push fails with `403 (Forbidden ... You need to have 'AddPackage')`: the feed gives the build identity
read access only. Feed settings, **Permissions**, select **<project> Build Service**, **Edit**, choose
**Feed Publisher (Contributor)**, **Save**. Run again.

**Expected:** the run succeeds, the feed shows `OrderApp.Discounts 1.0.0`, and the run has a pipeline artifact
called `packages`.

### 4. The same version again

Run the pipeline again with `1.0.0`.

**Expected:** `409 (Conflict - The feed already contains 'OrderApp.Discounts 1.0.0')`. A version is never replaced,
even after you delete it. Every publish needs a new version.

### 5. Promote

Artifacts, `orderapp`, click the package, **Promote**, choose **@Release**, **Promote**.

### 6. Use it from a second repo

Create a repo `Checkout` with these files:

`nuget.config`:

```xml
<?xml version="1.0" encoding="utf-8"?>
<configuration>
  <packageSources>
    <clear />
    <add key="orderapp" value="https://pkgs.dev.azure.com/<org>/<project>/_packaging/orderapp@Release/nuget/v3/index.json" />
  </packageSources>
</configuration>
```

`src/Checkout/Checkout.csproj`:

```xml
<Project Sdk="Microsoft.NET.Sdk">
  <PropertyGroup>
    <OutputType>Exe</OutputType>
    <TargetFramework>net10.0</TargetFramework>
    <ImplicitUsings>enable</ImplicitUsings>
    <Nullable>enable</Nullable>
  </PropertyGroup>
  <ItemGroup>
    <PackageReference Include="OrderApp.Discounts" Version="1.0.0" />
  </ItemGroup>
</Project>
```

`src/Checkout/Program.cs`:

```csharp
using OrderApp.Discounts;

decimal price = 200m;
Console.WriteLine($"Price: {price}, you pay: {Discount.Apply(price)}");
```

`azure-pipelines.yml`:

```yaml
trigger:
  - main

pool:
  vmImage: ubuntu-latest

steps:
  - task: UseDotNet@2
    inputs:
      version: 10.x
  - task: NuGetAuthenticate@1
  - script: dotnet run --project src/Checkout/Checkout.csproj
    displayName: Restore and run Checkout
```

**Expected:** `Price: 200, you pay: 180.0`.

### 7. Version 1.0.1

Change `PayRate` in `Discount.cs` (for example to `0.85m`), merge, and run the packages pipeline with `1.0.1`.
Promote 1.0.1 to `@Release`. In Checkout, change the version to `1.0.1`.

**Expected:** `you pay: 170.00`.

## Check yourself

- The feed has 1.0.0 and 1.0.1, both in `@Release`.
- Pushing an existing version gives 409.
- Checkout restores from the `@Release` view, with a `PackageReference`.

## Solutions and common problems

- **403, 'AddPackage'.** Give the build identity **Feed Publisher (Contributor)** on the feed. A pipeline in another
  project restores only if that project's build identity has at least **Feed Reader**.
- **NU1101: Unable to find package.** The version is not in the view you restore from. Promote it to `@Release`,
  or check the feed name and project in `nuget.config`.
- **401 on restore.** Add `NuGetAuthenticate@1` before the restore.
- **409 Conflict.** Use a new version number.
- **A public package is missing.** Turn on upstream sources (nuget.org) in Feed settings, or add the public source.
