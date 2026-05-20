// Plan:
// az deployment group create -g testBicep -f main.bicep --parameters deployIt=true --what-if

// Apply:
// az deployment group create -g testBicep -f main.bicep --parameters deployIt=true

param deployIt bool = false

var sas = [
  'mystacc12'
  'mystacc13'
  'mystacc14'
  'mystacc15'
]

resource storageaccounts 'Microsoft.Storage/storageAccounts@2021-02-01' = [
  for sa in sas: if (deployIt) {
    name: sa
    location: resourceGroup().location
    kind: 'StorageV2'
    sku: {
      name: 'Standard_LRS'
    }
  }
]

output saIds string[] = [for i in range(0, length(sas)): storageaccounts[i].id]
