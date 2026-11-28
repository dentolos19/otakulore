# 0001. .NET MAUI App

- Status: Accepted
- Date: 2026-11-28

## Context

The preferred stack is TypeScript with TanStack Start for web applications and Python with uv for services. Otakulore is a native client for Windows and Android that predates these conventions, and it went through WPF, UWP, WinUI, and MAUI iterations before being archived.

## Decision

Keep Otakulore on .NET 8 MAUI with C# and XAML, the .NET Community Toolkit, and AniList.NET. A rewrite as a TypeScript web app was not considered, since the project is archived and the conventions apply to style, not to framework migrations.

## Consequences

- Building needs the .NET SDK and MAUI workloads, and the Windows target builds only on Windows.
- None of the TypeScript or Python tooling, such as Bun, Ruff, or ty, applies. See [0002](0002-dotnet-tooling-in-justfile.md) for the commands used instead.
