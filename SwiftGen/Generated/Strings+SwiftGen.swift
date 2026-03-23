// swiftlint:disable all
// Generated using SwiftGen — https://github.com/SwiftGen/SwiftGen

import Foundation

// swiftlint:disable superfluous_disable_command file_length implicit_return prefer_self_in_static_references

// MARK: - Strings

// swiftlint:disable explicit_type_interface function_parameter_count identifier_name line_length
// swiftlint:disable nesting type_body_length type_name vertical_whitespace_opening_braces
internal enum L10n {
  /// Counter value: %d
  internal static func counterValue(_ p1: Int) -> String {
    return L10n.tr("Localizable", "counterValue", p1, fallback: "Counter value: %d")
  }
  /// SwiftGen, typed and visible
  internal static let demoHeroTitle = L10n.tr("Localizable", "demoHeroTitle", fallback: "SwiftGen, typed and visible")
  /// SwiftGen Showcase
  internal static let demoNavigationTitle = L10n.tr("Localizable", "demoNavigationTitle", fallback: "SwiftGen Showcase")
  /// This sample uses generated wrappers for colors, images, localized strings, custom fonts, and storyboard scenes across SwiftUI and UIKit.
  internal static let demoSubtitle = L10n.tr("Localizable", "demoSubtitle", fallback: "This sample uses generated wrappers for colors, images, localized strings, custom fonts, and storyboard scenes across SwiftUI and UIKit.")
  /// The bundled fonts are registered once at launch, then reused through generated FontFamily accessors.
  internal static let fontShowcaseBody = L10n.tr("Localizable", "fontShowcaseBody", fallback: "The bundled fonts are registered once at launch, then reused through generated FontFamily accessors.")
  /// Bebas Neue for hero copy
  internal static let fontShowcaseHeadline = L10n.tr("Localizable", "fontShowcaseHeadline", fallback: "Bebas Neue for hero copy")
  /// Custom fonts via SwiftGen
  internal static let fontShowcaseTitle = L10n.tr("Localizable", "fontShowcaseTitle", fallback: "Custom fonts via SwiftGen")
  /// Increment Counter
  internal static let swiftuiButton = L10n.tr("Localizable", "swiftuiButton", fallback: "Increment Counter")
  /// The image, colors, and typography all come from generated APIs, so the demo stays compiler-safe as resources evolve.
  internal static let swiftuiCardBody = L10n.tr("Localizable", "swiftuiCardBody", fallback: "The image, colors, and typography all come from generated APIs, so the demo stays compiler-safe as resources evolve.")
  /// SwiftUI screen with generated assets and fonts
  internal static let swiftuiCardTitle = L10n.tr("Localizable", "swiftuiCardTitle", fallback: "SwiftUI screen with generated assets and fonts")
  /// SwiftUI
  internal static let tabSwiftui = L10n.tr("Localizable", "tabSwiftui", fallback: "SwiftUI")
  /// UIKit
  internal static let tabUIKit = L10n.tr("Localizable", "tabUIKit", fallback: "UIKit")
  /// This tab is instantiated through StoryboardScene and styled with FontFamily, so UIKit gets the same typed resource access.
  internal static let uikitBody = L10n.tr("Localizable", "uikitBody", fallback: "This tab is instantiated through StoryboardScene and styled with FontFamily, so UIKit gets the same typed resource access.")
  /// Reload With SwiftGen
  internal static let uikitButton = L10n.tr("Localizable", "uikitButton", fallback: "Reload With SwiftGen")
  /// UIKit screen from generated storyboard scene
  internal static let uikitCardTitle = L10n.tr("Localizable", "uikitCardTitle", fallback: "UIKit screen from generated storyboard scene")
  /// Storyboard Demo
  internal static let uikitTitle = L10n.tr("Localizable", "uikitTitle", fallback: "Storyboard Demo")
}
// swiftlint:enable explicit_type_interface function_parameter_count identifier_name line_length
// swiftlint:enable nesting type_body_length type_name vertical_whitespace_opening_braces

// MARK: - Implementation Details

extension L10n {
  private static func tr(_ table: String, _ key: String, _ args: CVarArg..., fallback value: String) -> String {
    let format = BundleToken.bundle.localizedString(forKey: key, value: value, table: table)
    return String(format: format, locale: Locale.current, arguments: args)
  }
}

// swiftlint:disable convenience_type
private final class BundleToken {
  static let bundle: Bundle = {
    #if SWIFT_PACKAGE
    return Bundle.module
    #else
    return Bundle(for: BundleToken.self)
    #endif
  }()
}
// swiftlint:enable convenience_type
