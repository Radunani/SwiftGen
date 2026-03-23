//
//  SwiftGenApp.swift
//  SwiftGen
//
//  Created by Radu Nani on 19.03.2026.
//

import SwiftUI

@main
struct SwiftGenApp: App {
  init() {
    FontFamily.registerAllCustomFonts()
  }

  var body: some Scene {
    WindowGroup {
      ContentView()
    }
  }
}
