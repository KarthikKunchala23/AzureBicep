resource publicIp 'Microsoft.Network/publicIPAddresses@2025-07-01' = {
  name: 'pip-web-01'
  location: resourceGroup().location
  sku: { name: 'Standard' }
  properties: {
    publicIPAllocationMethod: 'Static'
  }
}
