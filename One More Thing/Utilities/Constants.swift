import Foundation

enum Constants {
    enum API {
        static let baseURL = "https://api.example.com/v1"
        static let timeout: TimeInterval = 30
    }
    
    enum Storage {
        static let appGroup = "group.com.yourcompany.iosapp2026"
    }
    
    enum FeatureFlags {
        static let enableAI = true
        static let enableLiquidGlass = true
        static let nativeWebView = true // iOS 26+
    }
}
