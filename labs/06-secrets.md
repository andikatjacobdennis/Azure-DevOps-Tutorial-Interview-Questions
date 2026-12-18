# Lab 6: A key nobody can see

Video 6: Identities, secrets and secretless sign-in. Free, except the optional Key Vault part (a few cents).
About 40 minutes.

You need: your project from lab 5. For tasks 3 to 5: an Azure subscription where you can create a resource group,
and an account that may create app registrations in Microsoft Entra ID (on a personal free account, you can).

## Tasks

1. Add a secret variable to a variable group.
2. Use it in a script and see `***` in the log.
3. Create an Azure service connection with workload identity federation, limited to one resource group.
4. Sign in to Azure with it from a pipeline.
5. Optional: create a Key Vault with one secret, and read it with `AzureKeyVault@2`.
6. Check the job authorization settings of your project.

## Steps

### 1 and 2. A secret variable

Pipelines, **Library**, `orderapp-settings` from lab 5. **+ Add**: name `DemoSecret`, any made-up value, then click
the lock to make it secret. **Save**.

Add a step to a pipeline that links the group:

```yaml
- pwsh: |
    Write-Host "The secret is: $env:DEMO_SECRET"
    Write-Host "Length: $($env:DEMO_SECRET.Length)"
  displayName: Use the secret
  env:
    DEMO_SECRET: $(DemoSecret)
```

**Expected:** `The secret is: ***` and the real length. Without the `env:` lines the variable is empty: secrets are
not given to scripts unless you map them.

### 3. A service connection with no secret

In the Azure portal, create a resource group, for example `rg-orderapp-lab`.

In Azure DevOps: Project settings, **Service connections**, **New service connection**, **Azure Resource Manager**.
Choose **Workload identity federation (automatic)**, scope **Subscription**, your subscription, and the resource group
`rg-orderapp-lab`. Name: `orderapp-azure`. Do **not** tick "Grant access permission to all pipelines". **Save**.

**Expected:** the connection page says **using workload identity federation with openid connect**, and shows an
**Issuer** and a **Subject identifier**. It has the Contributor role on `rg-orderapp-lab` only.

If you may not create app registrations, ask an admin to create one with a federated credential (issuer, subject and
audience `api://AzureADTokenExchange` from the **manual** option), and give it a role on the resource group.

### 4. Sign in from a pipeline

```yaml
- task: AzureCLI@2
  displayName: Sign in to Azure with no secret
  inputs:
    azureSubscription: orderapp-azure
    scriptType: pscore
    scriptLocation: inlineScript
    inlineScript: az group show --name rg-orderapp-lab --query "{name:name, location:location}" --output table
```

**Expected:** the first run asks for permission: **View**, **Permit**. Then the log shows
`az login --service-principal ... --federated-token ***` and your resource group.

### 5. Optional: Key Vault

In `rg-orderapp-lab`, create a Key Vault (Standard, **Azure role-based access control**). Give yourself the role
**Key Vault Secrets Officer** on the vault, and add a secret `PaymentApiKey` with any made-up value. Give the service
connection's app the role **Key Vault Secrets User** on the vault (Access control (IAM), **Add role assignment**;
search for the app by its name, shown under **Manage App registration** on the connection page).

```yaml
- task: AzureKeyVault@2
  displayName: Read the payment key from Key Vault
  inputs:
    azureSubscription: orderapp-azure
    KeyVaultName: <your vault>
    SecretsFilter: PaymentApiKey

- pwsh: Write-Host "Key length: $($env:PAYMENT_KEY.Length) characters"
  displayName: Use the key
  env:
    PAYMENT_KEY: $(PaymentApiKey)
```

**Expected:** the key is read, and only its length is printed.

**Clean up:** delete the resource group when you are done. A deleted vault is kept for its retention days; purge it
if you want the name back.

### 6. Job authorization settings

Project settings, Pipelines, **Settings**. Check that these are **On**:

- Limit variables that can be set at queue time
- Limit job authorization scope to current project for non-release pipelines
- Limit job authorization scope to prevent cross-run operations
- Protect access to repositories in YAML pipelines

## Check yourself

- The log shows `***` for your secret.
- The connection says workload identity federation.
- The sign-in step shows `--federated-token ***`.
- The identity has a role on one resource group only.

## Solutions and common problems

- **The secret is empty in the script.** Map it with `env:`. Secret variables are not environment variables by
  default.
- **"This pipeline needs permission to access a resource".** Permit the service connection (or the variable group)
  once for the pipeline.
- **AADSTS700213 or "no matching federated identity record".** The issuer or subject on the app does not match the
  connection. Copy both again from the connection page.
- **Key Vault: "Forbidden" or "does not have secrets get permission".** The vault uses Azure roles: give the app
  **Key Vault Secrets User** on the vault. Contributor is not enough to read secrets. New roles can take a few minutes.
- **The secret shows in the log.** It was changed before printing (for example base64). Masking hides only the exact
  text. Rotate the secret, and remove the step.
