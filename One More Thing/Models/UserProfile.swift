import Foundation
import SwiftData

@Model
final class UserProfile {
    @Attribute(.unique) var id: UUID
    var displayName: String
    var bio: String?
    var avatarURL: URL?
    var preferredTheme: AppTheme
    var joinedAt: Date
    
    init(
        id: UUID = UUID(),
        displayName: String,
        bio: String? = nil,
        avatarURL: URL? = nil,
        preferredTheme: AppTheme = .system,
        joinedAt: Date = Date()
    ) {
        self.id = id
        self.displayName = displayName
        self.bio = bio
        self.avatarURL = avatarURL
        self.preferredTheme = preferredTheme
        self.joinedAt = joinedAt
    }
}

enum AppTheme: String, Codable, CaseIterable {
    case light = "Light"
    case dark = "Dark"
    case system = "System"
}
