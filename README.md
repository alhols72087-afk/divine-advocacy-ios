# Divine Advocacy — iOS & Android Apps

**Divine Advocacy** is a native iOS application built with Swift and SwiftUI that empowers advocates, paralegals, and attorneys to manage legal advocacy cases, access legal resources, and support clients seeking justice.

---

## Features

| Screen | Description |
|--------|-------------|
| **Onboarding** | Animated 3-page introduction walkthrough |
| **Sign In** | Secure authentication with session persistence |
| **Home** | Dashboard with case stats, recent cases, and featured resources |
| **Cases** | Full case management — create, filter, search, update status, add notes |
| **Resources** | Categorized legal guides, templates, articles, and contacts |
| **Profile** | User profile, stats, edit profile, account settings |

### Case Management
- Create cases with type, priority, client name, and description
- Track status: New → Active → Pending → Resolved → Closed
- Add timestamped notes to any case
- Filter by status, search by title or client name
- Tab badge shows pending case count

### Legal Resources
- Categories: Legal Guides, Templates, Contacts, Articles, Videos
- Featured resource carousel
- Full-text search across title, description, and tags
- Read-time estimates

---

## Architecture

```
Divine Advocacy/
├── App/                        # Entry point, root navigation
│   ├── DivineAdvocacyApp.swift
│   └── ContentView.swift
├── Core/
│   └── Managers/               # Business logic & services
│       ├── AuthManager.swift
│       ├── CaseManager.swift
│       ├── ResourceManager.swift
│       └── NetworkManager.swift
├── Models/
│   └── Domain/                 # Pure Swift domain models
│       ├── AdvocacyCase.swift
│       ├── User.swift
│       ├── LegalResource.swift
│       └── AppNotification.swift
└── UI/
    ├── Components/             # Reusable SwiftUI views
    │   ├── CardView.swift
    │   ├── PrimaryButton.swift
    │   ├── StatusBadge.swift
    │   └── SectionHeader.swift
    └── Views/                  # Full screens
        ├── OnboardingView.swift
        ├── LoginView.swift
        ├── HomeView.swift
        ├── CasesView.swift
        ├── CaseDetailView.swift
        ├── NewCaseView.swift
        ├── ResourcesView.swift
        └── ProfileView.swift
```

**Pattern:** MVVM using `@StateObject` / `@EnvironmentObject` for state management and `@Observable`-compatible singletons (`AuthManager.shared`, `CaseManager.shared`, `ResourceManager.shared`).

---

## Requirements

| Requirement | Version |
|-------------|---------|
| Xcode | 15.4+ |
| iOS Deployment Target | 17.0+ |
| Swift | 5.10+ |
| Devices | iPhone & iPad |

---

## Getting Started

```bash
# Clone the repository
git clone https://github.com/alhols72087-afk/divine-advocacy-ios.git
cd divine-advocacy-ios

# Open in Xcode
open "Divine Advocacy.xcodeproj"
```

1. Select the **Divine Advocacy** scheme
2. Choose an iPhone 15 simulator (iOS 17+)
3. Press **⌘R** to build and run

**Demo credentials:**
- Email: `demo@divineadvocacy.org`
- Password: `demo123`

---

## CI/CD

GitHub Actions runs on every push to `main` and on all pull requests:

- **Build** — compiles for iOS Simulator (Xcode 15.4, iPhone 15 Pro)
- **SwiftLint** — enforces code style via `.swiftlint.yml`

See [`.github/workflows/ios-ci.yml`](.github/workflows/ios-ci.yml).

---

## Design

| Token | Value |
|-------|-------|
| Primary (Navy) | `#1A2744` |
| Accent (Gold) | `#C9A96E` |
| Background | iOS system grouped background |
| UI Framework | SwiftUI |
| Icons | SF Symbols |

---

---

## Android App

The Android app lives in the `android/` directory and mirrors the iOS app using **Kotlin + Jetpack Compose + Material 3**.

### Android Requirements

| Requirement | Version |
|-------------|---------|
| Android Studio | Hedgehog (2023.1.1)+ |
| Min SDK | 26 (Android 8.0) |
| Target SDK | 34 (Android 14) |
| Kotlin | 2.0.0 |
| Compose BOM | 2024.06.00 |

### Android Architecture

```
android/app/src/main/java/com/divineadvocacy/app/
├── DivineAdvocacyApp.kt          # Application class
├── MainActivity.kt               # Single activity host
├── data/
│   ├── model/                    # Kotlin data classes (AdvocacyCase, User, LegalResource)
│   └── repository/               # StateFlow-based repositories with SharedPreferences
├── ui/
│   ├── theme/                    # Material3 color scheme, typography
│   ├── navigation/               # NavGraph, Screen sealed class
│   ├── components/               # Reusable composables
│   └── screens/                  # Screen composables + ViewModels
│       ├── onboarding/           # HorizontalPager walkthrough
│       ├── auth/                 # Login screen
│       ├── home/                 # Dashboard
│       ├── cases/                # Cases list, detail, new case
│       ├── resources/            # Legal resources
│       └── profile/              # Profile + settings
```

### Android Getting Started

```bash
# Open the android module in Android Studio
open android/  # or File → Open → select android/ folder

# Or build from command line:
cd android
./gradlew assembleDebug
```

Use the same demo credentials: `demo@divineadvocacy.org` / `demo123`

---

## Roadmap

- [ ] Push notification support (APNS)
- [ ] Document attachment (PDF/image upload)
- [ ] Real backend API integration
- [ ] Biometric authentication (Face ID / Touch ID)
- [ ] Dark mode accent color refinements
- [ ] Unit & UI test suite

---

## License

MIT © Divine Advocacy Network
