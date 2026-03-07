[CmdletBinding()]
param ()

Set-StrictMode -Version latest

Write-Verbose "Checking for .NET SDK installation..."
if(-not (Get-Command dotnet -ErrorAction SilentlyContinue)) 
{
    Write-Error "The .NET SDK is not installed. Please install the .NET SDK to use this script."
    exit 1
}
