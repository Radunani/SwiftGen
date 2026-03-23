# SwiftGen Demo Project

This repository contains a small iOS demo app that shows how to use SwiftGen in a practical SwiftUI + UIKit project.

The goal is demonstration, not abstraction for its own sake. The app keeps the generated files checked in so you can inspect the SwiftGen output and immediately see how those APIs are used in app code.

## What this demo shows

- `xcassets` generates typed access to colors and images through `Asset`
- `strings` generates typed localized strings through `L10n`
- `fonts` generates typed access to bundled custom fonts through `FontFamily`
- `ib` generates typed storyboard scene access through `StoryboardScene`

## Project structure

- `SwiftGen.xcodeproj`: Xcode project for the demo app
- `SwiftGen/App`: SwiftUI entry point and main SwiftUI screen
- `SwiftGen/UIKit`: UIKit screen embedded in the SwiftUI app
- `SwiftGen/Resources`: assets, localization files, fonts, and storyboard resources
- `SwiftGen/Generated`: SwiftGen output checked into the repo
- `swiftgen.yml`: SwiftGen configuration used by this demo

## Where to look in code

- `SwiftGen/App/ContentView.swift`: SwiftUI usage of `Asset`, `L10n`, and `FontFamily`
- `SwiftGen/UIKit/UIKitDemoContainer.swift`: UIKit screen created from `StoryboardScene`
- `SwiftGen/UIKit/UIKitDemoViewController.swift`: UIKit usage of `Asset`, `L10n`, and `FontFamily`
- `SwiftGen/Generated/Assets+SwiftGen.swift`: generated asset API
- `SwiftGen/Generated/Strings+SwiftGen.swift`: generated string API
- `SwiftGen/Generated/Fonts+SwiftGen.swift`: generated font API
- `SwiftGen/Generated/Storyboards+SwiftGen.swift`: generated storyboard API

## How the demo uses SwiftGen

### Assets

Colors and images come from the asset catalog and are accessed with typed APIs such as:

```swift
Asset.background.swiftUIColor
Asset.accent.color
Asset.swiftGenMark.swiftUIImage
```

### Strings

Localized strings are read through generated keys instead of raw string literals:

```swift
L10n.demoNavigationTitle
L10n.swiftuiButton
L10n.counterValue(counter)
```

### Fonts

Bundled fonts are generated into `FontFamily` and used in both SwiftUI and UIKit:

```swift
FontFamily.BebasNeue.bold.swiftUIFont(size: 44)
FontFamily.SFUIText.medium.font(size: 17)
```

The app registers all custom fonts once at launch before using them.

### Storyboards

The UIKit tab is instantiated from a storyboard through a typed generated scene:

```swift
StoryboardScene.UIKitDemo.uiKitDemoViewController.instantiate()
```

This avoids stringly-typed storyboard identifiers in app code.

## Regenerate SwiftGen files

Run:

```bash
swiftgen config run
```

The configuration lives in `swiftgen.yml` and currently generates:

- `Assets+SwiftGen.swift`
- `Strings+SwiftGen.swift`
- `Fonts+SwiftGen.swift`
- `Storyboards+SwiftGen.swift`

## Demo resources used by SwiftGen

- `SwiftGen/Resources/Assets.xcassets`
- `SwiftGen/Resources/Localization`
- `SwiftGen/Resources/Fonts`
- `SwiftGen/Resources/Storyboards`

## Why this project is useful

This repo is a compact reference for showing teammates or learners what SwiftGen looks like in a real app:

- SwiftUI and UIKit can share the same generated resource APIs
- renaming assets or storyboard scenes becomes compiler-visible
- localized strings and fonts are easier to discover and reuse
- generated code stays separate from handwritten app code
