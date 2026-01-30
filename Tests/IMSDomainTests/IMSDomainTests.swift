import Testing
import Vapor
@testable import IMSDomain

@Suite("Domain Model Tests")
struct DomainModelTests {
    
    @Test("Good model initialization")
    func goodModelInitialization() async throws {
        // Given
        let id = UUID()
        let name = "Test Good"
        let description = "Test Description"
        let price = 10.99
        let quantity = 5.0
        
        let measurementType = MeasurementType(id: UUID(), name: "Weight")
        let measurementUnit = MeasurementUnit(id: UUID(), name: "kg", measurementType: measurementType)
        let category = FoodTypeCategory(id: UUID(), name: "Vegetables")
        let provider = Provider(id: UUID(), name: "Test Provider")
        
        // When
        let good = Good(
            id: id,
            createdAt: Date(),
            updatedAt: Date(),
            name: name,
            description: description,
            unit: measurementUnit,
            price: price,
            quantity: quantity,
            category: category,
            providers: [provider]
        )
        
        // Then
        #expect(good.id == id)
        #expect(good.name == name)
        #expect(good.description == description)
        #expect(good.price == price)
        #expect(good.quantity == quantity)
        #expect(good.unit.name == "kg")
        #expect(good.category.name == "Vegetables")
        #expect(good.providers.count == 1)
        #expect(good.providers.first?.name == "Test Provider")
    }
    
    @Test("Good model with multiple providers")
    func goodModelWithMultipleProviders() async throws {
        // Given
        let measurementType = MeasurementType(id: UUID(), name: "Volume")
        let measurementUnit = MeasurementUnit(id: UUID(), name: "L", measurementType: measurementType)
        let category = FoodTypeCategory(id: UUID(), name: "Beverages")
        let providers = [
            Provider(id: UUID(), name: "Provider 1"),
            Provider(id: UUID(), name: "Provider 2"),
            Provider(id: UUID(), name: "Provider 3")
        ]
        
        // When
        let good = Good(
            name: "Test Beverage",
            description: nil,
            unit: measurementUnit,
            price: 2.50,
            quantity: 1.0,
            category: category,
            providers: providers
        )
        
        // Then
        #expect(good.providers.count == 3)
        #expect(good.providers.contains { $0.name == "Provider 1" })
        #expect(good.providers.contains { $0.name == "Provider 2" })
        #expect(good.providers.contains { $0.name == "Provider 3" })
    }
}
