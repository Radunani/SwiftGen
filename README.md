# SwiftGen Showcase

This workspace contains a standalone iOS demo project that shows SwiftGen-style generated APIs used from both SwiftUI and UIKit.

## What is inside

- `SwiftGenShowcase.xcodeproj`: the generated Xcode project.
- `SwiftGenShowcase/App`: the SwiftUI app entry point and main tab UI.
- `SwiftGenShowcase/UIKit`: a UIKit view controller embedded in the SwiftUI app.
- `SwiftGenShowcase/Generated`: checked-in generated wrappers for assets and strings.
- `SwiftGenShowcase/Resources`: colors, image assets, and localized strings.
- `swiftgen.yml`: the SwiftGen configuration used to regenerate the wrappers.
- `Scripts/generate_xcodeproj.rb`: regenerates the `.xcodeproj` from the file layout.

## Regenerate the project

```bash
ruby Scripts/generate_xcodeproj.rb
```

## Regenerate SwiftGen files

If `swiftgen` is installed, the Xcode target runs it during builds. You can also run it manually:

```bash
swiftgen config run --config swiftgen.yml
```
