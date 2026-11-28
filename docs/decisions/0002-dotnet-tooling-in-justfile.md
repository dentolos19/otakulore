# 0002. .NET Tooling in Justfile

- Status: Accepted
- Date: 2026-11-28

## Context

The conventions define install and check commands for Bun and uv projects only. Otakulore is a .NET solution with a multi-target MAUI app, so those commands do not apply, and `dotnet run` needs a target framework when a project targets several.

## Decision

Use the closest .NET equivalents in the [`Justfile`](../../Justfile): `dotnet restore` for installs, `dotnet build` for builds, and `dotnet format` followed by `dotnet build` for checks. `start` runs `dotnet run` with a `framework` variable that defaults to the Windows target on Windows and the Android target elsewhere.

## Consequences

- Installs are not frozen, because the project has no NuGet lock file. Adding `RestorePackagesWithLockFile` would allow `dotnet restore --locked-mode`.
- On systems without the MAUI workloads, `install`, `build`, and `check` fail with `NETSDK1147` until `dotnet workload restore` runs.
- `dotnet build` reports existing nullable warnings without failing the check.
