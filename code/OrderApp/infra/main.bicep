// One web app for one environment: dev or prod. The pipeline runs this file on every deployment.
// Running it again changes only what is different: the file is the desired state.

@description('Which environment to create or update.')
@allowed([
  'dev'
  'prod'
])
param environmentName string

@description('The Azure region. By default, the region of the resource group.')
param location string = resourceGroup().location

@description('The shared App Configuration store that holds the feature flags.')
param appConfigName string

@description('The shared Application Insights that receives the telemetry.')
param appInsightsName string

var suffix = uniqueString(resourceGroup().id)

resource appConfig 'Microsoft.AppConfiguration/configurationStores@2024-05-01' existing = {
  name: appConfigName
}

resource insights 'Microsoft.Insights/components@2020-02-02' existing = {
  name: appInsightsName
}

// F1 is the free plan: no cost, but no slots, no always-on, and 60 CPU minutes a day.
resource plan 'Microsoft.Web/serverfarms@2024-04-01' = {
  name: 'plan-orderapp-${environmentName}'
  location: location
  kind: 'linux'
  sku: {
    name: 'F1'
    tier: 'Free'
  }
  properties: {
    reserved: true
  }
  tags: {
    purpose: 'tutorial'
    environment: environmentName
  }
}

resource site 'Microsoft.Web/sites@2024-04-01' = {
  name: 'app-orderapp-${environmentName}-${suffix}'
  location: location
  kind: 'app,linux'
  identity: {
    type: 'SystemAssigned'
  }
  properties: {
    serverFarmId: plan.id
    httpsOnly: true
    siteConfig: {
      linuxFxVersion: 'DOTNETCORE|10.0'
      minTlsVersion: '1.2'
      ftpsState: 'Disabled'
      appSettings: [
        {
          name: 'AppConfig__Endpoint'
          value: appConfig.properties.endpoint
        }
        {
          name: 'AppConfig__Label'
          value: environmentName
        }
        {
          // Where the app sends its telemetry. The app reads this setting by its name.
          name: 'APPLICATIONINSIGHTS_CONNECTION_STRING'
          value: insights.properties.ConnectionString
        }
        {
          // The service name for OpenTelemetry. On App Service, Application Insights shows each app
          // by its web app name instead (app-orderapp-dev-... and app-orderapp-prod-...).
          name: 'OTEL_SERVICE_NAME'
          value: 'orderapp-${environmentName}'
        }
      ]
    }
  }
  tags: {
    purpose: 'tutorial'
    environment: environmentName
  }
}

output appName string = site.name
output appUrl string = 'https://${site.properties.defaultHostName}'
output principalId string = site.identity.principalId
