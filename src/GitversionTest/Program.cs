using System.Diagnostics;
using System.Reflection;

var line = new string('-', 78);

var assembly = Assembly.GetEntryAssembly();
var assemblySource = "entry Assembly";
if(assembly == null)
{
    assembly = Assembly.GetExecutingAssembly();
    assemblySource = "executing Assembly";
}

var name = assembly.GetName();
var fileVersionAttr = assembly.GetCustomAttribute<AssemblyFileVersionAttribute>()?.Version;
var infoVersionAttr = assembly.GetCustomAttribute<AssemblyInformationalVersionAttribute>()?.InformationalVersion;

Console.WriteLine($"From {assemblySource}");
Console.WriteLine(line);
Console.WriteLine($".Name                        : {name.Name}");
Console.WriteLine($".Version                     : {name.Version?.ToString() ?? "<null>"}");
Console.WriteLine("Assembly attributes:");
Console.WriteLine($"AssemblyFileVersion          : {fileVersionAttr ?? "<null>"}");
Console.WriteLine($"AssemblyInformationalVersion : {infoVersionAttr ?? "<null>"}");

Console.WriteLine();
Console.WriteLine("From FileVersionInfo");
Console.WriteLine(line);
if (!string.IsNullOrEmpty(assembly.Location))
{
    var fvi = FileVersionInfo.GetVersionInfo(assembly.Location);
    Console.WriteLine($".FileVersion                 : {fvi.FileVersion}");
    Console.WriteLine($".ProductVersion              : {fvi.ProductVersion}");
}
else 
{
    Console.WriteLine(".FileVersion                 : <null>");
    Console.WriteLine(".ProductVersion              : <null>");
}
