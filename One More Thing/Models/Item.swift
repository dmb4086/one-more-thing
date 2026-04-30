import Foundation
import SwiftData

@Model
final class Item {
    var id: UUID
    var title: String
    var subtitle: String?
    var createdAt: Date
    var isFavorite: Bool
    var tags: [String]
    
    init(
        id: UUID = UUID(),
        title: String,
        subtitle: String? = nil,
        createdAt: Date = Date(),
        isFavorite: Bool = false,
        tags: [String] = []
    ) {
        self.id = id
        self.title = title
        self.subtitle = subtitle
        self.createdAt = createdAt
        self.isFavorite = isFavorite
        self.tags = tags
    }
}

extension Item {
    static var mockItems: [Item] {
        [
            Item(title: "Welcome to iOS 26", subtitle: "Liquid Glass & AI", tags: ["swiftui", "ios26"]),
            Item(title: "SwiftData Persistence", subtitle: "Modern data layer", isFavorite: true, tags: ["swiftdata"]),
            Item(title: "Foundation Models", subtitle: "On-device intelligence", tags: ["ai", "apple"])
        ]
    }
}
