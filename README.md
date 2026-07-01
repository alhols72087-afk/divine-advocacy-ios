# Divine Advocacy — iOS

A Christian spiritual companion app for intercessory prayer, Scripture reflection, and journaling — built with SwiftUI and SwiftData.

## Features

- **Home** — Daily Scripture verse, prayer stats, quick actions
- **Intercession** — Prayer list with categories, answered tracking, swipe actions
- **Scripture** — Curated advocacy-themed verses, favorites, share
- **Journal** — Private prayer journal with mood tags and search
- **Settings** — Daily reminder notifications, privacy-first local storage

## Requirements

- Xcode 15.0+
- iOS 17.0+
- macOS for building and running

## Getting Started

### Option A: XcodeGen (recommended)

```bash
brew install xcodegen
xcodegen generate
open "Divine Advocacy.xcodeproj"
```

### Option B: Open existing project

If `Divine Advocacy.xcodeproj` is already generated:

```bash
open "Divine Advocacy.xcodeproj"
```

Select the **Divine Advocacy** scheme, choose an iPhone simulator, and press **Run**.

## Project Structure

```
Divine Advocacy/
├── App/                    # App entry point and tab navigation
├── Core/
│   ├── Design/             # Design tokens (colors, typography)
│   └── Managers/           # Business logic (@Observable)
├── Models/Domain/          # SwiftData models
├── UI/
│   ├── Components/         # Reusable UI components
│   └── Screens/            # Feature screens
└── Resources/              # Assets and Scripture JSON
```

## Documentation

- [Product Requirements Document](docs/PDR.md)
- [Execution Plan](docs/EXECUTION_PLAN.md)

## Privacy

All prayer requests and journal entries are stored locally on device. No network calls or accounts in MVP.

## License

Copyright © 2026 Divine Advocacy. All rights reserved.
