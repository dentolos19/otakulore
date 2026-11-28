# Product Specifications

## Purpose

Otakulore is a single app for keeping up with anime and manga. It combines the [AniList](https://anilist.co) catalog and list tracking with links to third-party sites that host episodes and chapters, so users can discover, track, watch, and read in one place. The project is archived and no longer maintained.

## Users

- **Viewers**: Anyone browsing AniList data, schedules, and content providers. No account is needed.
- **AniList Members**: Users who log in with AniList OAuth to see their lists and track progress. The access token is stored in app preferences.

## Core Features

### Discovery

- The home page shows trending, most favorited, and most popular media, each with a link to the full search results. See [`HomePageModel`](src/Otakulore/Models/Pages/HomePageModel.cs).
- Search queries AniList with sort, media type, and on-list filters, and loads more results as the user scrolls.
- Media details show the overview, tags, characters, and relations. Character pages show the character's description.
- The schedules page lists upcoming airing episodes.

### Tracking

- The profile page shows the member's avatar and media entries, filtered by type and status and sorted by the chosen order.
- The track page creates, updates, or deletes an entry with status, progress, and start and completion dates. Media details prompt guests to log in first.

### Content Providers

- [`Otakulore.Providers`](src/Otakulore.Providers) scrapes [Gogoanime](src/Otakulore.Providers/Providers/GogoanimeProvider.cs) for anime episodes and [Manganato](src/Otakulore.Providers/Providers/ManganatoProvider.cs) for manga chapters with Html Agility Pack.
- From media details, the user searches a chosen provider with the media title prefilled, picks a source, and opens an episode player or chapter reader in an in-app web view.

### Settings

- The user picks the Dark, Green, or Lavender theme, logs in or out of AniList, sees the available providers, and reads the credits in [`Credits.txt`](src/Otakulore/Resources/Raw/Credits.txt).
- The flyout menu shows the app version and the remaining AniList API rate limit.

## Scope

### In Scope

- Windows and Android builds from one .NET MAUI project.
- Read access to AniList for everyone, and list tracking for logged-in AniList members.
- Links to content on third-party sites through scraping providers.

### Out of Scope

- Hosting, downloading, or caching episodes and chapters. Content stays on the provider sites, which may show advertisements.
- iOS, macOS, and other platforms.
- Further development, since the project is archived. Provider sites may have changed, so scraping can fail.
