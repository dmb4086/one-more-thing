import Foundation
import SwiftData
import Observation

@Observable
final class HomeViewModel {
    var items: [Item] = []
    var searchQuery: String = ""
    var isLoading: Bool = false
    var errorMessage: String?
    
    private let apiService: APIServiceProtocol
    
    init(apiService: APIServiceProtocol = APIService()) {
        self.apiService = apiService
    }
    
    var filteredItems: [Item] {
        if searchQuery.isEmpty { return items }
        return items.filter {
            $0.title.localizedCaseInsensitiveContains(searchQuery) ||
            ($0.subtitle ?? "").localizedCaseInsensitiveContains(searchQuery)
        }
    }
    
    func loadItems() async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            items = try await apiService.fetchItems()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func refresh() async {
        await loadItems()
    }
}
