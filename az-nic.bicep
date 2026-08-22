resource vnet 'Microsoft.Network/virtualNetworks@2025-07-01' existing = {
  name: 'vnet-gp-bicep'
}

resource subnet 'Microsoft.Network/virtualNetworks/subnets@2025-07-01' existing = {
  name: 'private-snet-web-01'
  parent: vnet
}

resource pip 'Microsoft.Network/publicIPAddresses@2025-07-01' existing = {
  name: 'pip-web-01'
}

resource nic 'Microsoft.Network/networkInterfaces@2025-07-01' = {
  name: 'gp-nic-01'
  location: resourceGroup().location
  properties: {
    ipConfigurations: [
      {
        name: 'ipconfig-nic-01'
        properties: {
          privateIPAllocationMethod: 'Dynamic'
          subnet: {
            id: subnet.id
          }
          publicIPAddress: {
            id: pip.id
          }
        }
      }
    ]
  }
}
