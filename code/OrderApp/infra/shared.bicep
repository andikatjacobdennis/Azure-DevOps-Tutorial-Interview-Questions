// Shared by every environment: one App Configuration store, on the free tier.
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

output appConfigName string = appConfig.name
