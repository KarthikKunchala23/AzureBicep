resource nsg 'Microsoft.Network/networkSecurityGroups@2025-07-01' existing = {
  name: 'gp-nsg'
}

resource vnet 'Microsoft.Network/virtualNetworks@2025-07-01' existing = {
  name: 'vnet-gp-bicep'
}

resource webSubnet 'Microsoft.Network/virtualNetworks/subnets@2025-07-01' = {
  name: 'private-snet-web-01'
  parent: vnet
  properties: {
    addressPrefix: '10.0.0.0/24'
    networkSecurityGroup: {
      id: nsg.id
    }
  }
}

resource dbSubnet 'Microsoft.Network/virtualNetworks/subnets@2025-07-01' = {
  name: 'private-snet-db-02'
  parent: vnet
  properties: {
    addressPrefix: '10.0.1.0/24'
    networkSecurityGroup: {
      id: nsg.id
    }
  }
}
