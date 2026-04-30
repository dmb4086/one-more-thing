# OneMoreThing — Architecture Overview

## Tech Stack
- **Language:** Swift 6.2
- **UI Framework:** SwiftUI (iOS 26+)
- **Design System:** Liquid Glass
- **Persistence:** SwiftData
- **Concurrency:** Swift Concurrency (async/await, structured tasks)
- **AI:** Foundation Models / Apple Intelligence (on-device)

## Project Structure
This is a standard Xcode app target layout (not SPM).

```
OneMoreThing/
├── App/
│   ├── OneMoreThingApp.swift   // Entry point, model container setup
│   └── RootView.swift         // Root with TabView + Navigation
├── Models/
│   ├── Item.swift             // SwiftData model
│   └── UserProfile.swift      // SwiftData model
├── ViewModels/
│   ├── HomeViewModel.swift    // @Observable + async/await
│   └── AIAssistViewModel.swift
├── Views/
│   ├── HomeView.swift         // List + searchable + refreshable
│   ├── ExploreView.swift      // WebView, Charts, Liquid Glass
│   ├── AIAssistView.swift     // Apple Intelligence UI
│   └── ProfileView.swift      // Settings, themes
├── Services/
│   └── APIService.swift       // Actor-isolated networking
└── Utilities/
    ├── Constants.swift
    └── ViewModifiers.swift    // Liquid Glass helpers
```

## Key Patterns
1. **@Observable** replaces ObservableObject for simpler state management.
2. **SwiftData** with `@Query` for reactive persistence.
3. **Actors** for thread-safe service layers.
4. **NavigationStack** with typed paths for deep linking.
5. **Native WebView** (iOS 26) removes UIViewRepresentable boilerplate.
6. **Liquid Glass** effects via `.glassEffect()` and containers.
7. **Foundation Models** integration ready with placeholders.

## iOS 26+ Features Used
- `WebView` (native SwiftUI)
- `RichTextEditor` (attributed strings)
- `glassEffect()` / `GlassEffectContainer`
- `TabView` minimize on scroll
- `NavigationStack` subtitles
- `@Animatable` macro for custom shapes
- Sheet morphing transitions
- SF Symbols draw effects
