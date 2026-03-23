import SwiftUI

struct ContentView: View {
  @State private var counter = 0

  var body: some View {
    TabView {
      NavigationStack {
        ScrollView {
          VStack(alignment: .leading, spacing: 24) {
            header
            fontShowcase
            resourceCard
            Button(L10n.swiftuiButton) {
              counter += 1
            }
            .buttonStyle(.borderedProminent)
            .font(FontFamily.SFUIText.bold.swiftUIFont(size: 17))
          }
          .padding(24)
        }
        .background(Asset.background.swiftUIColor.ignoresSafeArea())
        .navigationTitle(L10n.demoNavigationTitle)
      }
      .tabItem {
        Label(L10n.tabSwiftui, systemImage: "sparkles.rectangle.stack")
      }

      UIKitDemoContainer()
        .ignoresSafeArea(edges: .bottom)
        .tabItem {
          Label(L10n.tabUIKit, systemImage: "square.grid.2x2")
        }
    }
    .tint(Asset.accent.swiftUIColor)
  }

  private var header: some View {
    VStack(alignment: .leading, spacing: 12) {
      Text(L10n.demoHeroTitle)
        .font(FontFamily.BebasNeue.bold.swiftUIFont(size: 44))
      Text(L10n.demoSubtitle)
        .font(FontFamily.SFUIText.medium.swiftUIFont(size: 17))
        .foregroundStyle(.secondary)
      Text(L10n.counterValue(counter))
        .font(FontFamily.SFUIText.heavyItalic.swiftUIFont(size: 20))
        .foregroundStyle(Asset.accent.swiftUIColor)
    }
  }

  private var fontShowcase: some View {
    VStack(alignment: .leading, spacing: 12) {
      Text(L10n.fontShowcaseTitle)
        .font(.title3.weight(.semibold))

      Text(L10n.fontShowcaseHeadline)
        .font(FontFamily.BebasNeue.bold.swiftUIFont(size: 32))
        .foregroundStyle(Asset.accent.swiftUIColor)

      Text(L10n.fontShowcaseBody)
        .font(FontFamily.SFUIText.medium.swiftUIFont(size: 16))
        .foregroundStyle(.secondary)
    }
    .padding(20)
    .frame(maxWidth: .infinity, alignment: .leading)
    .background(.white.opacity(0.6))
    .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
  }

  private var resourceCard: some View {
    VStack(alignment: .leading, spacing: 16) {
      Asset.swiftGenMark.swiftUIImage
            .renderingMode(.template)

        .resizable()
        .scaledToFit()
        .foregroundStyle(Asset.accent.swiftUIColor)
        .frame(width: 96, height: 96)

      Text(L10n.swiftuiCardTitle)
        .font(FontFamily.SFUIText.bold.swiftUIFont(size: 20))

      Text(L10n.swiftuiCardBody)
        .font(FontFamily.SFUIText.medium.swiftUIFont(size: 16))
        .foregroundStyle(.secondary)
    }
    .padding(20)
    .frame(maxWidth: .infinity, alignment: .leading)
    .background(Asset.card.swiftUIColor)
    .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
  }
}

#Preview {
  ContentView()
}
