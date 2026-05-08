import SwiftUI
import Cocoa

// For testing.
struct ColorizedGhosttyIconView: View {
    var body: some View {
        if let image = ColorizedGhosttyIcon(
            screenColors: [.purple, .blue],
            ghostColor: .yellow,
            frame: .aluminum
        ).makeImage(in: .main) {
            Image(nsImage: image)
        } else {
            EmptyView()
        }
    }
}
