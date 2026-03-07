[CmdletBinding()]
param ()

Set-StrictMode -Version latest

Write-Verbose "Checking for GitVersion.Tool installation..."
$toolId = 'GitVersion.Tool'
$tool = dotnet tool list  $toolId --global --format json | 
    ConvertFrom-Json | 
    Select-Object -ExpandProperty data
if(-not $tool) 
{
    Write-Error "${toolId} is not installed. Please install it to use this script."
    exit 1
}
