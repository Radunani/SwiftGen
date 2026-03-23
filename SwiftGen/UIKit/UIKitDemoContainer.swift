import SwiftUI
import UIKit

struct UIKitDemoContainer: UIViewControllerRepresentable {
  func makeUIViewController(context: Context) -> UINavigationController {
    UINavigationController(
      rootViewController: StoryboardScene.UIKitDemo.uiKitDemoViewController.instantiate()
    )
  }

  func updateUIViewController(_ uiViewController: UINavigationController, context: Context) {}
}
