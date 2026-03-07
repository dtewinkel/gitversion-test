namespace Versions;

public record VersionData
{
    public required VersionDataPerAssembly CallingAssembly { get; init; }

    public required VersionDataPerAssembly ExecutingAssembly { get; init; }
}