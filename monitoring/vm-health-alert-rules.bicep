@description('Azure region')
param location string = resourceGroup().location

@description('Target Linux VM resource ID')
param vmResourceId string

@description('Action Group email recipient')
param alertEmail string = 'devops-alerts@example.com'

resource logAnalytics 'Microsoft.OperationalInsights/workspaces@2022-10-01' = {
  name: 'law-ops-observability'
  location: location
  properties: {
    sku: {
      name: 'PerGB2018'
    }
    retentionInDays: 30
  }
}

resource actionGroup 'Microsoft.Insights/actionGroups@2023-01-01' = {
  name: 'ag-sre-oncall'
  location: 'Global'
  properties: {
    groupShortName: 'SREOnCall'
    enabled: true
    emailReceivers: [
      {
        name: 'SRETeam'
        emailAddress: alertEmail
        useCommonAlertSchema: true
      }
    ]
  }
}

resource highCpuAlert 'Microsoft.Insights/metricAlerts@2018-03-01' = {
  name: 'alert-vm-high-cpu'
  location: 'Global'
  properties: {
    severity: 2
    enabled: true
    scopes: [
      vmResourceId
    ]
    evaluationFrequency: 'PT5M'
    windowSize: 'PT15M'
    criteria: {
      'odata.type': 'Microsoft.Azure.Monitor.SingleResourceMultipleMetricCriteria'
      allOf: [
        {
          name: 'PercentageCPU'
          metricName: 'Percentage CPU'
          operator: 'GreaterThan'
          threshold: 85
          timeAggregation: 'Average'
          criterionType: 'StaticThresholdCriterion'
        }
      ]
    }
    actions: [
      {
        actionGroupId: actionGroup.id
      }
    ]
  }
}

output workspaceId string = logAnalytics.id
