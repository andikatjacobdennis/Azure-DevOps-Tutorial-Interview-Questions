# Lab 8: Deploy to dev and prod

Video 8: CD, infrastructure as code and deployment strategies. **Free, with clean-up**: the web apps use the free
F1 plan and App Configuration uses the free tier. Delete the resource group at the end. About 60 minutes.

You need: your project from lab 7, and the Azure service connection `orderapp-azure` from lab 6, with the
Contributor role on your resource group. You must be allowed to give roles on that resource group (Owner, or
User Access Administrator) for task 5.

## Tasks

1. Add the Bicep files: `infra/shared.bicep` and `infra/main.bicep`.
2. Add `templates/deploy.yml`, and the Build, DeployDev and DeployProd stages.
3. Create the environments `orderapp-dev` and `orderapp-prod`, with an approval on prod.
4. Run the pipeline: dev deploys, prod waits for you. Check dev, then approve.
5. Give the web apps read access to App Configuration, and turn the `Banner` flag on in prod.
6. Roll back: run the prod stage of an older run again.
7. Clean up.

## Steps

### 1. Infrastructure as code

Copy `code/OrderApp/infra/main.bicep` and `shared.bicep` from this repository (video 8 version). `main.bicep` creates,
for one environment, an F1 Linux plan and a web app with a system-assigned identity. `shared.bicep` creates one
App Configuration store on the free tier.

Check them before any pipeline runs:

```powershell
az bicep build --file infra/main.bicep
az deployment group what-if --resource-group <your-rg> --template-file infra/shared.bicep
```

`what-if` shows what would be created or changed, and changes nothing.

### 2. The pipeline

Copy `templates/deploy.yml` and the video 8 `azure-pipelines.yml`. The Build stage now also runs `dotnet publish`,
zips the app, and keeps two pipeline artifacts: `app` and `infra`. Change `rg-orderapp-tutorial` to your resource
group.

### 3. Environments and an approval

Pipelines, **Environments**, **New environment**: `orderapp-dev`, resource **None**. Do the same for `orderapp-prod`.

Open `orderapp-prod`, **...**, **Approvals and checks**, **+**, **Approvals**. Add yourself as approver, and write the
instructions: `Check the dev website first: /total?amount=100 must return 90.` **Create**.

### 4. Run it

Merge to `main`. The first run asks for permission to use the environments: **View**, **Permit**.

**Expected:** Deploy to dev succeeds, and its last step prints `/total?amount=100 returns: 90`. Deploy to prod shows
**Waiting**. Open the dev website (the address is in the Bicep step's log), check it, then **Review**, **Approve**.

### 5. A feature flag

As an owner of the resource group, give both web apps' identities the role **App Configuration Data Reader** on the
App Configuration store:

```powershell
$store = az appconfig list -g <your-rg> --query "[0].id" -o tsv
foreach ($env in 'dev','prod') {
  $id = az deployment group show -g <your-rg> -n orderapp-$env --query properties.outputs.principalId.value -o tsv
  az role assignment create --assignee-object-id $id --assignee-principal-type ServicePrincipal --role "App Configuration Data Reader" --scope $store
}
```

Then create the flag `Banner` with the label `prod`, and turn it on:

```powershell
$storeName = az appconfig list -g <your-rg> --query "[0].name" -o tsv
az appconfig feature set --name $storeName --feature Banner --label prod --yes
az appconfig feature enable --name $storeName --feature Banner --label prod --yes
```

(Or in the Azure portal: open the store, **Feature manager**, **Create**.) Wait one minute, then open the prod website.

**Expected:** `OrderApp. This week only: 10% off every order!`, with no new deployment. Turn it off again, and the
banner goes away.

### 6. Roll back

Run the pipeline again (**Run pipeline** on `main`) and approve prod. Now roll back to the **older** run. The portal
offers **Rerun stage** only for a stage that failed, so retry the older run's prod stage with the web API. Find its
build id in the run's address (`buildId=`):

```powershell
az rest --method patch --resource 499b84ac-1321-427f-aa17-267ca6975798 `
  --url "https://dev.azure.com/<org>/<project>/_apis/build/builds/<older-build-id>/stages/DeployProd?api-version=7.1" `
  --body '{ "state": "retry", "forceRetryAllJobs": true }'
```

The older run's Deploy to prod stage waits for your approval again. Approve it.

**Expected:** after a minute, `/version` on prod shows the older run's number. The same, tested artifact was deployed
again: nothing was rebuilt.

### 7. Clean up

```powershell
az group delete --name <your-rg>
```

This deletes the web apps, the plans and the App Configuration store. If you made a Key Vault in lab 6, it is kept
for its retention days; purge it if you need the name again.

## Check yourself

- One build, two deployments: dev and prod show the same run number at `/version`.
- Prod waited for your approval.
- The banner turned on with no deployment.
- Rolling back used an older run's artifact.

## Solutions and common problems

- **The website check fails and the site returns 503.** The app could not start. Open the web app's **Log stream**
  in the portal. If it cannot read App Configuration, give it the role (task 5). The app in this repository starts
  anyway, with every flag off.
- **403 "Site Disabled" or "QuotaExceeded".** The F1 plan has daily limits (60 CPU minutes a day). An app that
  restarts again and again uses them up. Fix the cause, then wait for the quota to reset.
- **"The maximum number of Free ServerFarms allowed" or F1 is not available in your region.** Set `location` to
  another region in `main.bicep`'s parameters, or put both apps on one F1 plan.
- **AuthorizationFailed when the pipeline creates a role assignment.** Contributor cannot give roles. That is why
  task 5 is done once by an owner, not by the pipeline.
- **`/version` shows `local` right after a deployment.** The new setting `APP_VERSION` is used after the app restarts,
  which can take a minute. Ask again.
- **Deploy to prod did not wait.** The approval is on the environment, not in the YAML. Check that the stage uses
  `environment: orderapp-prod`.
