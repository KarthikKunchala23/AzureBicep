resource sa 'Microsoft.Storage/storageAccounts@2026-04-01' = [
  for i in range(0, 3): {
    name: 'gpbicep0${i}'
    location: 'southindia'
    sku: {
      name: 'Standard_LRS'
    }
    kind: 'StorageV2'
  }
]
