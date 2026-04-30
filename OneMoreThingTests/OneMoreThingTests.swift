import Testing
import Foundation
@testable import OneMoreThing

struct OneMoreThingTests {
    
    @Test func itemModelInitialization() async throws {
        let item = Item(title: "Test", subtitle: "Subtitle", isFavorite: true, tags: ["tag1"])
        #expect(item.title == "Test")
        #expect(item.isFavorite == true)
        #expect(item.tags.count == 1)
    }
    
    @Test func apiServiceFetch() async throws {
        let service = APIService()
        let items = try await service.fetchItems()
        #expect(!items.isEmpty)
    }
    
    @Test func viewModelFiltering() async throws {
        let vm = HomeViewModel()
        vm.items = Item.mockItems
        vm.searchQuery = "SwiftData"
        
        #expect(vm.filteredItems.count == 1)
        #expect(vm.filteredItems.first?.title == "SwiftData Persistence")
    }
}
