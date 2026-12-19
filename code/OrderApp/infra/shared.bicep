// Shared by every environment: one App Configuration store, on the free tier,
// and the monitoring: one Log Analytics workspace, one Application Insights and one alert.
param location string = resourceGroup().location

var suffix = uniqueString(resourceGroup().id)

resource appConfig 'Microsoft.AppConfiguration/configurationStores@2024-05-01' = {
  name: 'appcs-orderapp-${suffix}'
  location: location
  sku: {
    name: 'free'
  }
  tags: {
    purpose: 'tutorial'
  }
}

// Logs and traces are stored here, and KQL queries read them.
// The first 5 GB a month are free. The daily cap stops the workspace at 0.1 GB a day.
resource logs 'Microsoft.OperationalInsights/workspaces@2023-09-01' = {
  name: 'log-orderapp-${suffix}'
  location: location
  properties: {
    sku: {
      name: 'PerGB2018'
    }
    retentionInDays: 30
    workspaceCapping: {
      dailyQuotaGb: json('0.1')
    }
  }
  tags: {
    purpose: 'tutorial'
  }
}

// Application Insights shows requests, failures, dependencies and traces. Its data goes to the workspace above.
resource insights 'Microsoft.Insights/components@2020-02-02' = {
  name: 'appi-orderapp-${suffix}'
  location: location
  kind: 'web'
  properties: {
    Application_Type: 'web'
    WorkspaceResourceId: logs.id
  }
  tags: {
    purpose: 'tutorial'
  }
}

// An alert, written as code: every 5 minutes it runs a KQL query.
// It fires when any request in the last 5 minutes took more than 1 second (1000 milliseconds).
resource slowAlert 'Microsoft.Insights/scheduledQueryRules@2023-12-01' = {
  name: 'alert-orderapp-slow-requests'
  location: location
  properties: {
    displayName: 'OrderApp: slow requests'
    description: 'A request took more than 1 second. Look at the Performance page in Application Insights.'
    severity: 2
    enabled: true
    scopes: [
      insights.id
    ]
    evaluationFrequency: 'PT5M'
    windowSize: 'PT5M'
    criteria: {
      allOf: [
        {
          query: 'requests | where duration > 1000'
          timeAggregation: 'Count'
          operator: 'GreaterThan'
          threshold: 0
          failingPeriods: {
            numberOfEvaluationPeriods: 1
            minFailingPeriodsToAlert: 1
          }
        }
      ]
    }
    autoMitigate: true
  }
  tags: {
    purpose: 'tutorial'
  }
}

output appConfigName string = appConfig.name
output appInsightsName string = insights.name
