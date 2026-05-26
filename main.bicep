// ================================================================
// PROJECT: Azure CI/CD Pipeline with GitHub Actions
// AUTHOR: Nolwazi Hlongwane
// PURPOSE: Demonstrates automated IaC deployment via GitHub Actions
//          — infrastructure deployed on every push, no manual steps
// ================================================================

@description('The environment this deployment targets')
@allowed(['dev', 'test', 'prod'])
param environment string = 'dev'

@description('Short project identifier used in resource naming')
@maxLength(10)
param projectName string = 'afcicd'

@description('Azure region for all resources')
param location string = 'southafricanorth'

@description('Owner name for tagging')
param ownerName string = 'Nolwazi Hlongwane'

// ================================================================
// VARIABLES
// ================================================================

var storageAccountName = 'st${projectName}${environment}001'
var logWorkspaceName = 'log-${projectName}-${environment}-001'

var commonTags = {
  Environment: environment
  Project: projectName
  Owner: ownerName
  CostCentre: 'CloudEngineering'
  ManagedBy: 'GitHubActions-IaC'
  Pipeline: 'azure-cicd-pipeline-project'
}

// ================================================================
// RESOURCE 1: STORAGE ACCOUNT
// ================================================================

resource storageAccount 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: storageAccountName
  location: location
  tags: commonTags
  sku: {
    name: 'Standard_LRS'
  }
  kind: 'StorageV2'
  properties: {
    supportsHttpsTrafficOnly: true
    minimumTlsVersion: 'TLS1_2'
    allowBlobPublicAccess: false
    allowSharedKeyAccess: false
  }
}

// ================================================================
// RESOURCE 2: LOG ANALYTICS WORKSPACE
// ================================================================

resource logAnalyticsWorkspace 'Microsoft.OperationalInsights/workspaces@2022-10-01' = {
  name: logWorkspaceName
  location: location
  tags: commonTags
  properties: {
    sku: {
      name: 'PerGB2018'
    }
    retentionInDays: 30
    workspaceCapping: {
      dailyQuotaGb: 1
    }
  }
}

// ================================================================
// OUTPUTS
// ================================================================

output storageAccountName string = storageAccount.name
output storageAccountId string = storageAccount.id
output logWorkspaceName string = logAnalyticsWorkspace.name
output logWorkspaceId string = logAnalyticsWorkspace.id
output deploymentEnvironment string = environment
output resourceLocation string = location
