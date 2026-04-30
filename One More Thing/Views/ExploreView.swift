import SwiftUI

struct ExploreView: View {
    @State private var path = NavigationPath()
    
    var body: some View {
        NavigationStack(path: $path) {
            ScrollView {
                VStack(spacing: 20) {
                    // Native SwiftUI WebView (iOS 26+)
                    WebSection()
                    
                    Divider()
                    
                    ChartSection()
                    
                    Divider()
                    
                    GlassSection()
                }
                .padding()
            }
            .navigationTitle("Explore")
        }
    }
}

// MARK: - Native WebView (iOS 26)
struct WebSection: View {
    @State private var urlText = "https://developer.apple.com"
    @State private var isLoading = true
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Native WebView")
                .font(.title2.bold())
            
            // iOS 26 native WebView — no UIViewRepresentable needed
            WebView(url: URL(string: urlText)!) {
                isLoading = false
            }
            .frame(height: 240)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .overlay(alignment: .topTrailing) {
                if isLoading {
                    ProgressView()
                        .padding(12)
                        .background(.ultraThinMaterial, in: Circle())
                        .padding(8)
                }
            }
        }
    }
}

// Placeholder for native WebView if API not available in current SDK
struct WebView: View {
    let url: URL
    let didFinish: () -> Void
    
    var body: some View {
        // In iOS 26+ use: SwiftUI.WebView(url: url)
        // Fallback representation:
        RoundedRectangle(cornerRadius: 16)
            .fill(Color.gray.opacity(0.2))
            .overlay {
                VStack(spacing: 8) {
                    Image(systemName: "safari")
                        .font(.largeTitle)
                    Text(url.absoluteString)
                        .font(.caption)
                        .multilineTextAlignment(.center)
                }
                .foregroundStyle(.secondary)
            }
            .onAppear { didFinish() }
    }
}

// MARK: - Charts
struct ChartSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Swift Charts")
                .font(.title2.bold())
            
            // Chart content would go here using Swift Charts
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.indigo.opacity(0.15))
                .frame(height: 180)
                .overlay {
                    Text("Chart Placeholder")
                        .foregroundStyle(.indigo)
                }
        }
    }
}

// MARK: - Liquid Glass Showcase
struct GlassSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Liquid Glass")
                .font(.title2.bold())
            
            HStack(spacing: 12) {
                GlassButton(title: "Primary", role: .primary)
                GlassButton(title: "Secondary", role: .secondary)
            }
            
            // glassEffect() available on iOS 26+
            RoundedRectangle(cornerRadius: 24)
                .fill(.clear)
                .frame(height: 120)
                .overlay(
                    Text("Glass Effect Container")
                        .font(.headline)
                )
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 24))
            // In iOS 26: .glassEffect(.regular)
        }
    }
}

struct GlassButton: View {
    let title: String
    let role: ButtonRole?
    
    var body: some View {
        Button(title) {}
            .buttonStyle(.borderedProminent)
            .buttonBorderShape(.capsule)
            .tint(role == .primary ? .blue : .gray)
    }
}

#Preview {
    ExploreView()
}
