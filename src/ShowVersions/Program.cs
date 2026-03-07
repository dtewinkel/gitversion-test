using System.Text.Json;
using Versions;

Console.WriteLine(JsonSerializer.Serialize(VersionProvider.GetVersions(), new JsonSerializerOptions { WriteIndented = true }));
