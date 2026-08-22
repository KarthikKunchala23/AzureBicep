var nsgName = 'gp-nsg'
var any = '*'

var sshRuleName = 'in-allow-ssh-admin'
var sshRulePriority = 400
var SshPort = '22'

var svcTagInternet = 'Internet'
var httpDestIp = '10.0.0.4'
var httpPort = '80'
var HttpRuleName = 'in-allow-http-from-internet-to-10-0-0-4'
var httpRulePriority = 410

resource nsg 'Microsoft.Network/networkSecurityGroups@2025-07-01' = {
  name: nsgName
  location: resourceGroup().location
  properties: {
    securityRules: [
      {
        name: sshRuleName
        properties: {
          description: 'Allow SSH for admin access'
          protocol: 'Tcp'
          sourcePortRange: any
          destinationPortRange: SshPort
          sourceAddressPrefix: any
          destinationAddressPrefix: any
          access: 'Allow'
          priority: sshRulePriority
          direction: 'Inbound'
        }
      }
      {
        name: HttpRuleName
        properties: {
          description: 'Allow HTTP from the internet service tag to 10.0.0.4'
          protocol: 'Tcp'
          sourcePortRange: any
          destinationPortRange: httpPort
          sourceAddressPrefix: svcTagInternet
          destinationAddressPrefix: httpDestIp
          access: 'Allow'
          priority: httpRulePriority
          direction: 'Inbound'
        }
      }
    ]
  }
}
