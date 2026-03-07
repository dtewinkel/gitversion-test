namespace Versions;

public record VersionDataPerAssembly
{
    public required string? Name { get; init; }
    public required Version? Version { get; init; }
    public required string? AssemblyFileVersion { get; init; }
    public required string? AssemblyInformationalVersion { get; init; }
}