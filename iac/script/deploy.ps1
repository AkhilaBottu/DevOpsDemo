param(
    [string]$ResourceGroup,
    [string]$Location,
    [string]$ParamFilePath
)

Write-Host "=== Azure Bicep Deployment Script ==="
Write-Host "Resource Group : $ResourceGroup"
Write-Host "Location       : $Location"
Write-Host "Parameter File : $ParamFilePath"
Write-Host "===================================="

# Validate file exists
if (!(Test-Path $ParamFilePath)) {
    Write-Error "Parameter file not found: $ParamFilePath"
    exit 1
}

# Run Deployment
az deployment group create `
    --resource-group $ResourceGroup `
    --template-file "../DevOps/iac/bicep/main.bicep" `
    --parameters @$ParamFilePath `
    --location $Location

if ($LASTEXITCODE -eq 0) {
    Write-Host "Deployment completed successfully!"
}
else {
    Write-Error "Deployment failed."
    exit 1
}
