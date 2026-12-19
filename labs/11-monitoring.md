# Lab 11: Monitor your app

Video 11: Monitoring with Application Insights and KQL. **Uses your Azure free account, with clean-up.** The
Log Analytics workspace is free up to 5 GB a month, and its daily cap stops it at 0.1 GB a day. The log alert costs
about 1.50 US dollars a month, charged by the hour, so a few cents if you delete it the same day. Delete the resource
group at the end. About 60 minutes.

You need: your project and pipeline from lab 8 (dev and prod web apps, deployed from `main`), and PowerShell.

## Tasks

1. Add Log Analytics, Application Insights and the alert to `infra/shared.bicep`.
2. Send the connection string to each web app, and turn on telemetry with one line of code.
3. Add the slow `/receipt` endpoint, and deploy through a pull request.
4. Run the traffic script.
5. Find the slow request and its trace.
6. Write two KQL queries.
7. Wait for the alert to fire, and make a bug from the slow request.
8. Clean up.

## Steps

### 1. The monitoring, as code

Copy `code/OrderApp/infra/shared.bicep` from this repository (video 11 version). Next to the App Configuration store
from lab 8, it now creates:

- a Log Analytics workspace `log-orderapp-...` (`PerGB2018`, 30 days, a daily cap of 0.1 GB),
- Application Insights `appi-orderapp-...`, with `WorkspaceResourceId` pointing to the workspace,
- a log search alert `alert-orderapp-slow-requests`: every 5 minutes it runs `requests | where duration > 1000`,
  and fires when the count is greater than 0.

The file has a new output, `appInsightsName`.

### 2. Connection string and code

Copy `code/OrderApp/infra/main.bicep` and `code/OrderApp/templates/deploy.yml`. `main.bicep` has a new parameter,
`appInsightsName`, and sets the app setting `APPLICATIONINSIGHTS_CONNECTION_STRING` from the resource. `deploy.yml`
passes `appInsightsName` from the shared deployment's outputs to `main.bicep`.

In `src/OrderApp/OrderApp.csproj`, add the package:

```xml
<PackageReference Include="Microsoft.OpenTelemetry" Version="1.2.0" />
```

In `Program.cs`, before `builder.Build()`:

```csharp
using Microsoft.OpenTelemetry;

if (!string.IsNullOrEmpty(builder.Configuration["APPLICATIONINSIGHTS_CONNECTION_STRING"]))
{
    builder.UseMicrosoftOpenTelemetry(options => options.Exporters = ExportTarget.AzureMonitor);
}
builder.Services.AddHttpClient();
```

On your PC the setting is empty, so nothing is sent.

### 3. A slow endpoint

Add the `/receipt` endpoint from `code/OrderApp/src/OrderApp/Program.cs`. It calls `/total` over HTTP, then waits
1.5 seconds. Make a branch, a work item and a pull request, as in the earlier labs. Merge, check dev, and approve
prod.

**Expected:** `https://<prod web app>.azurewebsites.net/receipt?amount=100` returns
`Receipt: amount 100, total 90.0` after about 1.5 seconds.

### 4. Traffic

Copy `code/OrderApp/tools/traffic.ps1`, then:

```powershell
.\tools\traffic.ps1 -Url https://<prod web app>.azurewebsites.net -Minutes 4
```

**Expected:** after four minutes, about `Done: 275 calls to /total, 55 to /receipt, 27 bad requests.` Your numbers
will be close to these. Wait 3 to 5 minutes: telemetry takes a few minutes to arrive.

### 5. Find the slow request

In the Azure portal, open Application Insights `appi-orderapp-...`.

- **Overview:** failed requests, server response time and server requests show the traffic.
- **Investigate**, **Performance:** `GET /receipt` is the slowest, about 1.5 seconds. `GET /total` is under 1 ms.
- Select `GET /receipt`, **Samples**, and open one. **Expected:** the end-to-end transaction shows `GET /receipt`
  (1.5 s), a dependency `GET /total`, and the request `GET /total` inside it.
- **Investigate**, **Failures:** `GET /total` has failed requests with result code **400**: the `amount=abc` calls.
- **Investigate**, **Application map:** the prod app calls App Configuration and itself.

### 6. Two KQL queries

**Monitoring**, **Logs**. Close the queries window, and switch from **Simple mode** to **KQL mode**.

```kusto
requests
| where timestamp > ago(1h)
| summarize calls = count(), avg_ms = round(avg(duration), 1), p95_ms = round(percentile(duration, 95), 1) by name
| order by avg_ms desc
```

**Expected:** `GET /receipt` at the top with about 1500 ms.

```kusto
requests
| where timestamp > ago(1h)
| where success == false
| summarize failures = count() by name, resultCode
| order by failures desc
```

**Expected:** `GET /total`, `400`, the same number as the bad requests from the script. A row for
`GET /robots933456.txt` with `404` is normal: App Service asks for it to check that the app is up.

Optional, a chart:

```kusto
requests
| where timestamp > ago(30m)
| summarize avg_ms = avg(duration) by bin(timestamp, 1m), name
| render timechart
```

### 7. The alert, and a bug

**Monitoring**, **Alerts**. **Expected:** `OrderApp: slow requests`, severity 2, **Fired** during the traffic run.
Open it: *Why did this alert fire?* shows how many slow requests the query found.

Make a work item template, once: open a slow `GET /receipt` sample again, **Create work item**, **Create work item
template**, **Create a new template**. Tracking system **Azure DevOps**, a name such as `OrderApp bug`, and your
project URL, `https://dev.azure.com/<org>/<project>`. **Create Template**.

Reload the page, open the sample again, **Create work item**, pick your template, then **Create a bug for this
request**. Azure DevOps opens a new bug, with a link back to the request and its details. Give it a clear title,
remove the details you do not need, and save it. Link it to your monitoring story with **Add link**, **Related**.

### 8. Clean up

```powershell
az group delete --name <your-rg>
```

This deletes the web apps, App Configuration, the workspace, Application Insights and the alert rule.

## Check yourself

- `GET /receipt` is the slowest operation, about 1.5 seconds.
- Its transaction shows the call to `/total` inside it.
- Your query finds the 400 errors.
- The alert fired, and your bug links back to the request.

## Solutions and common problems

- **No data in Application Insights.** Wait 5 minutes. Then check the web app's **Environment variables** for
  `APPLICATIONINSIGHTS_CONNECTION_STRING`. If it is missing, the deployment did not pass `appInsightsName`: check
  `deploy.yml`. The app reads the setting when it starts, so restart it once after the first deployment.
- **The data stops in the middle of the day.** The workspace reached its daily cap of 0.1 GB. It starts again the next
  day. Do not run the traffic script for hours.
- **The alert did not fire.** It runs every 5 minutes and looks at the last 5 minutes. Run the traffic script again,
  and wait up to 10 minutes. Check that the rule is **Enabled**.
- **The new template is not in the Create work item menu.** Reload the whole page, then open the sample again.
- **The application map shows `app-orderapp-dev-...` and `app-orderapp-prod-...`, not `orderapp-dev`.** On App
  Service, Application Insights names each app by its web app name. That is fine.
- **The bug has the caller's city and region in it.** Application Insights copies them from the request. Remove them
  before you share the bug.
