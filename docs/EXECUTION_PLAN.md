# Divine Advocacy — Execution Plan

## Phase 1: Project Foundation ✅

- [x] Create Xcode project structure (`Divine Advocacy/`)
- [x] Configure `project.yml` for XcodeGen
- [x] Set up folder layout: `App/`, `Core/Managers/`, `Models/Domain/`, `UI/Components/`, `UI/Screens/`
- [x] Add GitHub Actions CI workflow (build validation placeholder)
- [x] Write PDR and execution plan docs

## Phase 2: Domain & Data Layer ✅

- [x] Define SwiftData models: `PrayerRequest`, `JournalEntry`, `FavoriteVerse`
- [x] Create bundled `ScriptureData.json` with curated verses
- [x] Implement `ScriptureManager` for offline verse loading
- [x] Implement `PrayerManager` for prayer CRUD
- [x] Implement `JournalManager` for journal CRUD
- [x] Implement `NotificationManager` for daily reminders

## Phase 3: Design System ✅

- [x] `DesignTokens` — colors, typography, spacing
- [x] Reusable components: `DACard`, `DAPrimaryButton`, `DAEmptyState`, `DAScriptureCard`, `DAPrayerRow`

## Phase 4: Screens ✅

- [x] `HomeView` — dashboard with daily verse and stats
- [x] `IntercessionView` — prayer list with filters
- [x] `AddPrayerView` — create/edit prayer sheet
- [x] `ScriptureView` — browse and favorite verses
- [x] `ScriptureDetailView` — verse detail with share
- [x] `JournalView` — journal list
- [x] `AddJournalEntryView` — create/edit entry sheet
- [x] `SettingsView` — reminders and about

## Phase 5: App Shell ✅

- [x] `DivineAdvocacyApp` — SwiftData container, dependency injection
- [x] `ContentView` — tab navigation (Home, Intercession, Scripture, Journal, Settings)
- [x] App icon placeholder in Assets

## Phase 6: Verification (on macOS)

1. Open `Divine Advocacy.xcodeproj` in Xcode 15+
2. Select iPhone 15 simulator, build and run
3. Verify: add prayer → mark answered → add journal → favorite verse → set reminder
4. Run `xcodebuild -scheme "Divine Advocacy" -destination 'platform=iOS Simulator,name=iPhone 15' build`

## File Map

```
Divine Advocacy/
├── App/
│   ├── DivineAdvocacyApp.swift
│   └── ContentView.swift
├── Core/
│   ├── Design/DesignTokens.swift
│   └── Managers/
│       ├── PrayerManager.swift
│       ├── ScriptureManager.swift
│       ├── JournalManager.swift
│       └── NotificationManager.swift
├── Models/Domain/
│   ├── PrayerRequest.swift
│   ├── JournalEntry.swift
│   └── FavoriteVerse.swift
├── UI/
│   ├── Components/
│   └── Screens/
└── Resources/
    ├── Assets.xcassets/
    └── ScriptureData.json
```

## Next Steps (Post-MVP)

- WidgetKit home screen widget with daily verse
- iCloud sync via CloudKit
- Apple Watch companion for quick prayer review
- Localization (ES, PT)
