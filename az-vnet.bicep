resource vnet 'Microsoft.Network/virtualNetworks@2025-07-01' = {
  name: 'vnet-gp-bicep'
  location: resourceGroup().location
  properties: {
    addressSpace: {
      addressPrefixes: [
        '10.0.0.0/16'
      ]
    }
    dhcpOptions: {
      dnsServers: []
    }
    subnets: [
      {
        name: 'private-snet-web-01'
        properties: {
          addressPrefix: '10.0.0.0/24'
        }
      }
      {
        name: 'private-snet-db-02'
        properties: {
          addressPrefix: '10.0.1.0/24'
        }
      }
    ]
  }
}
