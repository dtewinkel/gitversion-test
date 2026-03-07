# GitVersion Test

Project for testen the workings of GitVersion, a tool for generating semantic version numbers based on Git history.

The project provides:

- Console applications that output their version numbers.
- Tests with branches for the different workflows (GitHub and GitHubFlow) to test their effects on version numbers.
- Tests with branches with and without tags to demonstrate the effect on version numbers.

## Version Properties

### In project Files

- `Version` = `$(VersionPrefix)
- `VersionPrefix`
- `VersionSuffix`
- [`IncludeSourceRevisionInInformationalVersion`](https://learn.microsoft.com/en-us/dotnet/core/compatibility/sdk/8.0/source-link).
  Enable or disable including `SourceRevisionId` property as metadata in `InformationalVersion` number. Defaults to `true`.
  Breaking change since .NET 8.

### For NuGet packages

## Resources

- [GitVersion](https://gitversion.net).
- [Semantic Versioning 2.0.0](https://semver.org/).
- NuGet [Package versioning](https://learn.microsoft.com/en-us/nuget/concepts/package-versioning).
- Xavier Decoster: [Semantic Versioning & auto-incremented NuGet package versions](https://www.xavierdecoster.com/post/2013/04/29/semantic-versioning-auto-incremented-nuget-package-versions.html).
- Dennis Doomen: [How to use GitVersion to get sensible versioning](https://www.dennisdoomen.com/2022/02/gitversion.html).

