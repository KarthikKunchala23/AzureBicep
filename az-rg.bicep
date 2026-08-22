targetScope = 'subscription'

resource rg 'Microsoft.Resources/resourceGroups@2025-04-01' = {
  location: 'southindia'
  name: 'gp-az-rg'
}
