[CmdletBinding()]
param (
    [Parameter()]
    [switch] $AllowInstall,

    [Parameter()]
    [switch] $AllowUpdate
)

Set-StrictMode -Version latest

& $PSScriptRoot/helpers/Test-GitVersionIsInstalled.ps1
& $PSScriptRoot/helpers/Test-DotnetIsInstalled.ps1

$rootPath = Join-Path $PSScriptRoot .. -Resolve
$srcPath = Join-Path $rootPath src -Resolve
$outPath = Join-Path $rootPath out -Resolve
$solution = Join-Path $srcPath 'ShowVersions.slnx' -Resolve
$exeProject = Join-Path $srcPath ShowVersions 'ShowVersions.csproj' -Resolve
$nugetProject = Join-Path $srcPath Versions 'Versions.csproj' -Resolve
$exeName = 'ShowVersions.exe'
$exePath = Join-Path $outPath $exeName -Resolve

$gitVersionData = dotnet gitversion $rootPath | ConvertFrom-Json

dotnet restore $solution --verbosity quiet
dotnet build $solution --configuration Release --no-restore --verbosity quiet
dotnet publish $exeProject --output $outPath --configuration Release --no-restore --no-build --verbosity quiet
dotnet pack $nugetProject --output $outPath --configuration Release --no-restore --no-build --verbosity quiet

$exeVersionData = & $exePath | ConvertFrom-Json

$gitVersionData
$exeVersionData
