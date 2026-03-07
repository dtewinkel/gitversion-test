[CmdletBinding()]
param (
    [Parameter()]
    [switch] $AllowInstall,

    [Parameter()]
    [switch] $AllowUpdate
)

Set-StrictMode -Version latest

& $PSScriptRoot/helpers/Test-DotnetIsInstalled.ps1

$toolId = 'gitversion.Tool'
Write-Verbose "Checking for GitVersion.Tool installation..."
$tool = dotnet tool list  $toolId --global --format json | 
    ConvertFrom-Json | 
    Select-Object -ExpandProperty data
if($tool) 
{
    $currentVersion = $tool.Version
    $latestVersion = (dotnet tool search $toolId | Select-String "^$toolId\s+(?<version>[0-9.]+)\s+").Matches[0].Groups['version'].Value

    if($currentVersion -ne $latestVersion)
    {
        if($AllowUpdate) 
        {
            Write-Verbose "Updating GitVersion.Tool from ${currentVersion} to ${latestVersion}..."
            dotnet tool update $toolId --global --verbosity quiet
        }
        else 
        {
            Write-Warning "GitVersion.Tool ${currentVersion} is installed, but outdated. Use -AllowUpdate to update it to version ${latestVersion}."
        }
    }
}
else 
{
    if($AllowInstall) 
    {
        Write-Verbose "Installing GitVersion.Tool..."
        dotnet tool install $toolId --global --verbosity quiet
    }
    else 
    {
        Write-Error "GitVersion.Tool is not installed. Use -AllowInstall to install it."
        exit 2
    }
}