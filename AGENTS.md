# Agent Instructions

Otakulore is an archived .NET MAUI app for Windows and Android that tracks anime and manga through AniList and opens episodes and chapters from third-party content providers. The app lives in `src/Otakulore`, and the content providers live in the `src/Otakulore.Providers` class library.

## Commands

- `just setup`: Prepare the project by running `just install`.
- `just install`: Restore NuGet packages for the solution.
- `just start`: Run the app on Windows, or on a connected Android device or emulator on other systems. Override the target with `framework=<tfm>`.
- `just build`: Build the solution.
- `just check`: Format the code with `dotnet format`, then build.

## Stack

.NET 8 MAUI with the .NET Community Toolkit (MVVM and MAUI), AniList.NET, Html Agility Pack, Markdig, Humanizer, and Uranium UI Font Awesome icons.

## Rules

- Building the app needs the MAUI workloads (`dotnet workload restore`). The Windows target only builds on Windows, so other systems build Android alone.
- Register pages, page models, and services with the `PageService`, `SingletonService`, or `TransientService` attributes in [`src/Otakulore/Utilities/Attributes`](src/Otakulore/Utilities/Attributes); [`MauiHelper.SetupServices`](src/Otakulore/MauiHelper.cs) discovers them by reflection.
- Add new content providers to `src/Otakulore.Providers/Providers` by implementing `IAnimeProvider` or `IMangaProvider`, then list them in [`ContentService`](src/Otakulore/Services/ContentService.cs).

## Documentation

- [Product Specifications](PRODUCT.md)
- [Design System](DESIGN.md)
- [Documentation Guidelines](docs/README.md)
