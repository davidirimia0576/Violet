# Violet Injector (Windows x64)

A Windows 11 desktop UI prototype for the Violet project.

## Current status

This is a **UI and file-metadata inspection preview only**. It does not exploit, jailbreak, inject into, or modify an iPhone. The execution button is intentionally disabled.

## Build

Requirements:
- Windows 11 x64
- .NET 8 SDK

From this directory:

```powershell
dotnet build -c Release
dotnet run
```

## Release review checklist

Before implementing any device operation, review the exact release file and its accompanying source/documentation. Confirm supported devices and build numbers, prerequisites, signing model, required privileges, recovery procedure, and integrity/hash information. Do not run an untrusted release file merely to test it.
