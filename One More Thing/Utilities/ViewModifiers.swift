import SwiftUI

// MARK: - Animatable Macro Placeholder
// iOS 26 introduces @Animatable macro — no more manual animatableData.
// Usage:
//   @Animatable
//   struct MyShape: Shape { ... }

// MARK: - Liquid Glass Helpers
extension View {
    /// Applies a glass-like background with blur and subtle border
    func glassCard(cornerRadius: CGFloat = 20) -> some View {
        self
            .padding()
            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: cornerRadius))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .stroke(.white.opacity(0.2), lineWidth: 1)
            )
    }
}

// MARK: - Scroll Edge Effect (iOS 26)
struct ScrollEdgeFade: ViewModifier {
    func body(content: Content) -> some View {
        content
            .scrollClipDisabled(false)
        // In iOS 26: .scrollEdgeEffect(.fade)
    }
}

// MARK: - Sheet Morphing Helper
extension View {
    /// Morphing sheet transition helper for iOS 26
    func morphingSheet(isPresented: Binding<Bool>) -> some View {
        self
            .sheet(isPresented: isPresented) {
                // iOS 26 supports .sheetMorphing() on presentation detents
            }
    }
}
