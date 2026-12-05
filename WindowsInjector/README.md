# Violet Injector (Windows x64)

A compact Windows 11 desktop companion for the Violet project, using the Violet purple theme.

## Current status

This is a **UI and file-metadata inspection preview only**. It does not exploit, jailbreak, inject into, or modify an iPhone. The execution button is intentionally disabled.

## Download and runtime

The GitHub Actions build is published as a compact, framework-dependent, single-file Windows x64 executable.

- Download the `Violet-Injector-Windows-x64` artifact from the latest successful **Build Violet Injector (Windows)** workflow.
- Extract the ZIP and run `VioletInjector.exe`.
- Install the **.NET 8 Desktop Runtime (x64)** if Windows reports that the required framework is missing.

The smaller build deliberately uses the installed .NET Desktop Runtime instead of bundling the entire runtime (which made the self-contained executable much larger).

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
