# Divine Advocacy — Product Requirements Document

## 1. Overview

**Product Name:** Divine Advocacy  
**Platform:** iOS 17.0+  
**Framework:** SwiftUI + SwiftData  
**Bundle ID:** `com.divineadvocacy.app`

Divine Advocacy is a Christian spiritual companion app centered on the biblical theme of divine advocacy — Christ and the Holy Spirit interceding on behalf of believers. The app helps users pray for others, reflect on Scripture, and journal their spiritual journey in a calm, distraction-free environment.

## 2. Goals

- Provide daily encouragement through curated Scripture on advocacy and intercession
- Enable users to maintain an intercessory prayer list with status tracking
- Offer a private prayer journal with answered-prayer marking
- Keep all data on-device for privacy (no accounts, no cloud sync in MVP)
- Deliver a beautiful, accessible native iOS experience

## 3. Target Users

- Christians seeking structured intercessory prayer tools
- Individuals who want Scripture-based encouragement on advocacy themes
- Users who value privacy and offline-first spiritual apps

## 4. Core Features (MVP)

### 4.1 Home Dashboard
- Daily Scripture verse card (rotates from curated library)
- Summary stats: active prayers, answered prayers, journal entries
- Quick actions to add prayer or journal entry

### 4.2 Intercession (Prayer List)
- Create, edit, and delete prayer requests
- Categorize by person, situation, gratitude, or other
- Mark prayers as answered with optional note
- Filter by active vs. answered

### 4.3 Scripture Library
- Curated verses on divine advocacy, intercession, and comfort
- Browse by category (Advocacy, Intercession, Comfort, Hope)
- Favorite verses
- Share verse text via system share sheet

### 4.4 Prayer Journal
- Write dated journal entries with optional mood tag
- Link entries to prayer requests (optional)
- Search and filter entries

### 4.5 Settings
- Daily reminder toggle and time picker
- About screen with app mission statement
- Privacy note (local-only data)

## 5. Non-Functional Requirements

| Requirement | Target |
|---|---|
| Minimum iOS | 17.0 |
| Language | Swift 5.9+ |
| Persistence | SwiftData |
| Architecture | SwiftUI + @Observable managers |
| Accessibility | VoiceOver labels, Dynamic Type |
| Privacy | No network calls in MVP; no analytics |

## 6. Design Principles

- Warm, reverent palette: deep navy, gold accents, soft cream backgrounds
- Serif headings (New York / system serif) for Scripture
- Generous whitespace; minimal chrome
- SF Symbols for iconography

## 7. Out of Scope (MVP)

- User accounts / cloud sync
- Push notifications server
- Social sharing beyond system share sheet
- In-app purchases
- Audio devotionals

## 8. Success Metrics

- App builds and runs on iOS 17+ simulators and devices
- All CRUD flows work for prayers and journal entries
- Scripture library loads offline from bundled JSON
- Daily reminder schedules via UNUserNotificationCenter
