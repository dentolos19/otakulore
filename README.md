<img alt="Otakulore" src="banner.png">

---

Otakulore is a .NET MAUI app for Windows and Android for tracking, watching, and reading anime and manga. It browses the [AniList](https://anilist.co) catalog, syncs your AniList lists, and finds episodes and chapters from third-party content providers.

The project is archived and no longer maintained. For an actively developed alternative, see [Aniyomi](https://aniyomi.org). Earlier iterations live on the [wpf-1](https://github.com/dentolos19/Otakulore/tree/iteration/wpf-1), [uwp](https://github.com/dentolos19/Otakulore/tree/iteration/uwp), [wpf-2](https://github.com/dentolos19/Otakulore/tree/iteration/wpf-2), [winui](https://github.com/dentolos19/Otakulore/tree/iteration/winui), and [maui](https://github.com/dentolos19/Otakulore/tree/iteration/maui) branches, and screenshots are in [`docs/`](docs).

## Features

- **Discovery**: Trending, most favorited, and most popular anime and manga on the home page.
- **Search**: AniList search with sort, media type, and on-list filters.
- **Details**: Media overviews with tags, characters, and relations, plus character pages.
- **Schedules**: Upcoming airing episodes from AniList.
- **Tracking**: AniList login to view your lists and save status, progress, and dates.
- **Content Providers**: Episodes from Gogoanime and chapters from Manganato in an in-app viewer.
- **Themes**: Dark, Green, and Lavender color themes.

## Tech Stack

- [.NET MAUI](https://dotnet.microsoft.com/apps/maui) for the Windows and Android app.
- [AniList.NET](https://github.com/dentolos19/anilistnet) for the AniList GraphQL API.
- [.NET Community Toolkit](https://learn.microsoft.com/dotnet/communitytoolkit/) for MVVM and MAUI helpers.
- [Html Agility Pack](https://html-agility-pack.net) for scraping content providers.
- [Markdig](https://github.com/xoofx/markdig) and [Humanizer](https://github.com/Humanizr/Humanizer) for descriptions and text formatting.
- [Uranium UI](https://github.com/enisn/UraniumUI) for Font Awesome icons.

## Getting Started

### Prerequisites

- [.NET SDK](https://dotnet.microsoft.com/download) 8.0 or newer with the MAUI workloads
- [Android SDK](https://developer.android.com/studio) for Android builds
- [Windows 10](https://www.microsoft.com/windows) 1809 or newer for Windows builds
- [Just](https://just.systems)

### Setup

1. Install the .NET workloads the app needs.

   ```sh
   dotnet workload restore
   ```

2. Run `just setup` to restore NuGet packages.

   ```sh
   just setup
   ```

3. Run `just start` to launch the app on Windows, or on a connected Android device or emulator elsewhere.

   ```sh
   just start
   ```

## Documentation

- [Agent Instructions](AGENTS.md)
- [Product Specifications](PRODUCT.md)
- [Design System](DESIGN.md)
- [Documentation Guidelines](docs/README.md)

## License

Licensed under the [MIT License](LICENSE).
