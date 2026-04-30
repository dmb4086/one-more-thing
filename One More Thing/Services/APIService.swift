import Foundation

// MARK: - Protocol
protocol APIServiceProtocol: Sendable {
    func fetchItems() async throws -> [Item]
}

// MARK: - Implementation
actor APIService: APIServiceProtocol {
    private let session: URLSession
    private let decoder: JSONDecoder
    
    init(session: URLSession = .shared) {
        self.session = session
        self.decoder = JSONDecoder()
        self.decoder.dateDecodingStrategy = .iso8601
        self.decoder.keyDecodingStrategy = .convertFromSnakeCase
    }
    
    func fetchItems() async throws -> [Item] {
        // Replace with your actual API endpoint
        guard let url = URL(string: "https://api.example.com/items") else {
            throw APIError.invalidURL
        }
        
        let (data, response) = try await session.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw APIError.invalidResponse
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw APIError.httpStatus(code: httpResponse.statusCode)
        }
        
        // Decode your DTOs here; returning mock data for scaffolding
        // return try decoder.decode([ItemDTO].self, from: data).map(\.toModel)
        
        // Simulated network delay for scaffolding
        try await Task.sleep(for: .milliseconds(300))
        return Item.mockItems
    }
}

// MARK: - Errors
enum APIError: LocalizedError {
    case invalidURL
    case invalidResponse
    case httpStatus(code: Int)
    case decodingError(Error)
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "The URL provided was invalid."
        case .invalidResponse:
            return "The server response was invalid."
        case .httpStatus(let code):
            return "HTTP error with status code \(code)."
        case .decodingError(let error):
            return "Failed to decode response: \(error.localizedDescription)"
        }
    }
}
