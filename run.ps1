[CmdletBinding()]
param (
    [Parameter()]
    [switch] $AllowInstall,

    [Parameter()]
    [switch] $AllowUpdate
)

Write-Verbose "Running installation script with parameters: AllowInstall=$AllowInstall, AllowUpdate=$AllowUpdate"
& $PSScriptRoot/scripts/install.ps1 -AllowInstall:$AllowInstall -AllowUpdate:$AllowUpdate
