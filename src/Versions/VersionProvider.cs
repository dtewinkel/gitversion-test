using System.Reflection;

namespace Versions;

public static class VersionProvider
{
    public static VersionData GetVersions()
    {
        var callingAssembly = Assembly.GetCallingAssembly();
        var executingAssembly = Assembly.GetExecutingAssembly();

        return new VersionData
        {
            CallingAssembly = new VersionDataPerAssembly
            {
                Name = callingAssembly.GetName().Name,
                Version = callingAssembly.GetName().Version,
                AssemblyFileVersion = callingAssembly.GetCustomAttribute<AssemblyFileVersionAttribute>()?.Version,
                AssemblyInformationalVersion = callingAssembly.GetCustomAttribute<AssemblyInformationalVersionAttribute>()
                    ?.InformationalVersion
            },
            ExecutingAssembly = new VersionDataPerAssembly
            {
                Name = executingAssembly.GetName().Name,
                Version = executingAssembly.GetName().Version,
                AssemblyFileVersion = executingAssembly.GetCustomAttribute<AssemblyFileVersionAttribute>()?.Version,
                AssemblyInformationalVersion = executingAssembly.GetCustomAttribute<AssemblyInformationalVersionAttribute>()
                    ?.InformationalVersion
            }

        };
    }
}

