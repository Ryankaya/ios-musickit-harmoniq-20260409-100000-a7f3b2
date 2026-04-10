# Harmoniq — Sonic Aura Music Discovery

A production-quality iOS app built with **MusicKit** that transforms Apple Music into an immersive, mood-driven discovery experience. Every song generates a unique animated "Sonic Aura" — a living gradient visualization driven by the track's genre.

## Feature Demonstrated: MusicKit

MusicKit (iOS 15+) gives apps first-class access to the Apple Music catalog and the user's personal library, along with a high-quality playback engine via `ApplicationMusicPlayer`.

### Key MusicKit APIs Used

| API | Purpose |
|-----|---------|
| `MusicAuthorization.request()` | Request access to Apple Music |
| `MusicCatalogSearchRequest` | Full-text search across the Apple Music catalog |
| `ApplicationMusicPlayer` | System-level music playback with lock-screen controls |
| `Song.artwork?.url(width:height:)` | High-resolution album art |
| `ApplicationMusicPlayer.shared.state` | Reactive playback state (playing, paused, stopped) |
| `ApplicationMusicPlayer.shared.playbackTime` | Real-time progress tracking |

## Architecture: MVVM

```
Views (SwiftUI)
  └── ViewModels (ObservableObject / @Published / @MainActor)
        └── Services (MusicService — MusicKit abstraction)
              └── Models (Track, MoodCategory, PlaybackState)
```

### Components

| Layer | Files |
|-------|-------|
| **Models** | `Track`, `MoodCategory`, `PlaybackState` |
| **Services** | `MusicService` — wraps all MusicKit calls |
| **ViewModels** | `AuthorizationViewModel`, `SearchViewModel`, `PlayerViewModel`, `DiscoverViewModel` |
| **Views** | `DiscoverView`, `SearchView`, `PlayerView`, `MiniPlayerView`, `AuthorizationView` |
| **Components** | `AuraVisualizerView`, `TrackRowView`, `MoodChipView` |
| **Utilities** | `AuraGenerator` — maps genre → 3-color gradient |

## Features

- **Mood-Based Discovery** — six moods (Energized, Focused, Chill, Happy, Melancholic, Romantic) each trigger a tailored Apple Music catalog search
- **Sonic Aura Visualizer** — animated, pulsing, rotating radial gradient that reacts to playback state; colors driven by genre
- **Full-Screen Player** — album art scaling animation, live scrubber, playback controls
- **Mini Player** — persistent bottom bar with live track info and quick controls
- **Catalog Search** — debounced live search with `MusicCatalogSearchRequest`
- **Authorization Flow** — beautiful onboarding screen with Settings deep-link fallback

## Requirements

- iOS 16.2+
- Xcode 15+
- Apple Music subscription (for playback; catalog search works without one)
- `com.apple.developer.musickit` entitlement enabled in the Apple Developer Portal

## Apple Documentation

- [MusicKit Overview](https://developer.apple.com/documentation/musickit)
- [MusicCatalogSearchRequest](https://developer.apple.com/documentation/musickit/musiccatalogsearchrequest)
- [ApplicationMusicPlayer](https://developer.apple.com/documentation/musickit/applicationmusicplayer)
- [Requesting Access to Apple Music Library](https://developer.apple.com/documentation/musickit/requesting_access_to_apple_music_library)
- [Applying MusicKit Entitlements](https://developer.apple.com/documentation/musickit/applying_musickit_entitlements)
