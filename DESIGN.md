# Design System

## Principles

- Dark, media-first screens where cover art carries the color. Surfaces stay flat and muted so posters stand out.
- One layout for desktop and phone, with a popover flyout for navigation and a navigation stack for detail pages.
- Screenshots of the [Windows](docs/windows-0.png) and [Android](docs/android-0.png) apps are in [`docs/`](docs).

## Framework

- .NET MAUI XAML pages in [`src/Otakulore/Pages`](src/Otakulore/Pages), each bound to a page model in [`src/Otakulore/Models/Pages`](src/Otakulore/Models/Pages) with the .NET Community Toolkit MVVM source generators.
- [`MainPage`](src/Otakulore/Pages/MainPage.xaml) is a `FlyoutPage` with Home, Schedules, Profile, and Settings, plus the app version and the AniList rate limit.
- Global control styles live in [`Styles.xaml`](src/Otakulore/Resources/Styles/Styles.xaml) and read theme colors through `DynamicResource`, so themes switch at runtime. [`GeneratedStyles.xaml`](src/Otakulore/Resources/Styles/GeneratedStyles.xaml) is the unused MAUI template and is not merged.
- The navigation bar is hidden on Windows and shown on Android.

## Tokens

### Colors

Each theme in [`src/Otakulore/Resources/Themes`](src/Otakulore/Resources/Themes) defines the same keys, and [`App.UpdateTheme`](src/Otakulore/App.xaml.cs) swaps the merged dictionary. Dark is the default.

| Token          | Dark      | Green     | Lavender  |
| -------------- | --------- | --------- | --------- |
| `TextColor`    | `#ffffff` | `#ffffff` | `#ffffff` |
| `SubtextColor` | `#c8c8c8` | `#c8c8c8` | `#c8c8c8` |
| `Theme1`       | `#212129` | `#063b00` | `#371b58` |
| `Theme2`       | `#323949` | `#0a5d00` | `#4c3575` |
| `Theme3`       | `#3d3e51` | `#089000` | `#5b4b8a` |
| `Theme4`       | `#40445a` | `#1fc600` | `#7858a6` |
| `Theme5`       | `#4c5265` | `#0eff00` | None      |

- `Theme1` is the page background. `Theme2` is used for cards, buttons, the navigation bar, and the flyout header and footer. `Theme3` backs the format badges on media cards.
- The app icon background is `#f4d4c1`, and the splash screen background is `#512bd4`.

### Typography

- All text uses Poppins from [`Resources/Fonts`](src/Otakulore/Resources/Fonts) through the `FontFamily` theme key.
- Section headings, such as the home page rows and the flyout title, are 24 points.

### Shape

- Frames have no padding, a `Theme2` background, and an 8-point corner radius.
- Images fill their bounds with `AspectFill`, and activity indicators are 32 points, or 64 on phones.

## Components

- **Media Cards**: Frames with cover art, a translucent format badge, and a truncated title, shown in horizontal rows on the home page. Search, schedules, and provider results use vertical lists.
- **Icons**: Font Awesome solid glyphs from Uranium UI, defined in [`Glyphs.xaml`](src/Otakulore/Resources/Styles/Glyphs.xaml). Season icons are SVGs in [`Resources/Images`](src/Otakulore/Resources/Images).
- **Web Views**: AniList login and the provider episode player and chapter reader use a full-page `WebView`.

## Assets

- The app icon is artwork from [SPY×FAMILY](https://wikipedia.org/wiki/Spy_%C3%97_Family) and is copied to [`docs/icon.png`](docs/icon.png).
- [`banner.png`](banner.png) is rendered from an HTML source at 1280 × 320 and scaled 2×.
