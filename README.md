# OneMoreThing

A modern iOS app built with the latest Apple technologies for 2026.

## Requirements
- Xcode 26+
- iOS 26.0+
- Swift 6.2+
- macOS 15.5+ (for development)

## Tech Stack
- **SwiftUI** — Declarative UI with iOS 26 enhancements
- **SwiftData** — Native data persistence
- **Swift 6 Concurrency** — `async/await`, actors, structured concurrency
- **Liquid Glass** — Apple's new design language
- **Foundation Models** — On-device AI ready
- **Swift Testing** — Modern test framework

## Project Structure
```
OneMoreThing/
├── OneMoreThing/
│   ├── App/
│   │   ├── OneMoreThingApp.swift      // Entry point + SwiftData container
│   │   └── RootView.swift           // Root with TabView + Navigation
│   ├── Models/
│   │   ├── Item.swift               // SwiftData @Model
│   │   └── UserProfile.swift        // User profile model + AppTheme
│   ├── ViewModels/
│   │   ├── HomeViewModel.swift      // @Observable + async loading
│   │   └── AIAssistViewModel.swift  // AI responses with concurrency
│   ├── Views/
│   │   ├── HomeView.swift           // List, searchable, refreshable
│   │   ├── ExploreView.swift        // WebView, Charts, Liquid Glass
│   │   ├── AIAssistView.swift       // Apple Intelligence chat-style UI
│   │   └── ProfileView.swift        // Settings, theming, account
│   ├── Services/
│   │   └── APIService.swift         // Actor-based networking layer
│   ├── Utilities/
│   │   ├── Constants.swift
│   │   └── ViewModifiers.swift      // Liquid Glass helpers
│   ├── Resources/
│   │   ├── Assets.xcassets/
│   │   └── Preview Content/
│   └── Info.plist
├── OneMoreThingTests/
│   └── OneMoreThingTests.swift
├── Documentation/
│   └── Architecture.md
└── README.md
```

## Quick Start
1. Open this folder in **Xcode 26**.
2. Create a new iOS App project or add these files to your existing project.
3. Select a target device or simulator running **iOS 26**.
4. Build and run (**Cmd + R**).

## Architecture
See `Documentation/Architecture.md` for full details.
