@description('virtual machine name')
param vmName string

@description('admin username of vm')
param adminuserName string

@secure()
@description('admin password for vm')
param adminPassword string

resource nic 'Microsoft.Network/networkInterfaces@2025-07-01' existing = {
  name: 'gp-nic-01'
}

resource sa 'Microsoft.Storage/storageAccounts@2026-04-01' = {
  name: 'gpvmbicep01'
  location: resourceGroup().location
  sku: {
    name: 'Standard_LRS'
  }
  kind: 'StorageV2'
}

var bootDiagBlobEndpoint = sa.properties.primaryEndpoints.blob

resource vm 'Microsoft.Compute/virtualMachines@2026-03-01' = {
  name: vmName
  location: resourceGroup().location
  properties: {
    hardwareProfile: {
      vmSize: 'Standard_D2s_v3'
    }

    osProfile: {
      computerName: vmName
      adminUsername: adminuserName
      adminPassword: adminPassword
      linuxConfiguration: {
        disablePasswordAuthentication: false
      }
    }

    storageProfile: {
      imageReference: {
        publisher: 'Canonical'
        offer: 'ubuntu-24_04-lts'
        sku: 'server'
        version: 'latest'
      }

      osDisk: {
        name: 'osdisk-web-01'
        caching: 'ReadWrite'
        createOption: 'FromImage'
        managedDisk: {
          storageAccountType: 'Standard_LRS'
        }
      }
    }

    networkProfile: {
      networkInterfaces: [
        {
          id: nic.id
        }
      ]
    }

    diagnosticsProfile: {
      bootDiagnostics: {
        enabled: true
        storageUri: bootDiagBlobEndpoint
      }
    }
  }
}
