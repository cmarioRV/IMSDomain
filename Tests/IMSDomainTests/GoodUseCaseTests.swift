//
//  GoodUseCaseTests.swift
//  IMSDomain
//
//  Created by Mario Rúa on 25/08/25.
//

import Testing
import Vapor
@testable import IMSDomain

@Suite("Good Use Case Tests")
struct GoodUseCaseTests {
    
    // MARK: - Mock Service
    struct MockGoodService: GoodServiceProtocol {
        var createGoodsResult: [Good] = []
        var getGoodsResult: [Good] = []
        var getGoodsFromCsvResult: [Good] = []
        var getGoodsByPriceResult: [Good] = []
        
        var createGoodsCalled = false
        var getGoodsCalled = false
        var getGoodsFromCsvCalled = false
        var getGoodsByPriceCalled = false
        
        func createGoods(_ goods: [Good], on req: Request) async throws -> [Good] {
            createGoodsCalled = true
            return createGoodsResult
        }
        
        func getGoods(from csvContent: String, on req: Request) async throws -> [Good] {
            getGoodsFromCsvCalled = true
            return getGoodsFromCsvResult
        }
        
        func getGoods(on req: Request) async throws -> [Good] {
            getGoodsCalled = true
            return getGoodsResult
        }
        
        func getGoodByPrice(min: Double, max: Double, on req: Request) async throws -> [Good] {
            getGoodsByPriceCalled = true
            return getGoodsByPriceResult
        }
    }
    
    // MARK: - Test Helpers
    func createTestGood(name: String = "Test Good") -> Good {
        let measurementType = MeasurementType(id: UUID(), name: "Weight")
        let measurementUnit = MeasurementUnit(id: UUID(), name: "kg", measurementType: measurementType)
        let category = FoodTypeCategory(id: UUID(), name: "Vegetables")
        let provider = Provider(id: UUID(), name: "Test Provider")
        
        return Good(
            id: UUID(),
            name: name,
            description: "Test Description",
            unit: measurementUnit,
            price: 10.99,
            quantity: 5.0,
            category: category,
            providers: [provider]
        )
    }
    
    func createMockRequest() throws -> Request {
        let app = Application(.testing)
        defer { app.shutdown() }
        return Request(application: app, on: app.eventLoopGroup.next())
    }
    
    // MARK: - Tests
    @Test("Create goods use case success")
    func createGoodsUseCaseSuccess() async throws {
        // Given
        let testGoods = [createTestGood(name: "Apple"), createTestGood(name: "Banana")]
        var mockService = MockGoodService()
        mockService.createGoodsResult = testGoods
        
        let useCase = GoodsUseCase(service: mockService)
        let request = CreateGoodsRequest(goods: testGoods, req: try createMockRequest())
        
        // When
        let response = try await useCase.createGoods(request)
        
        // Then
        #expect(mockService.createGoodsCalled == true)
        #expect(response.goods.count == 2)
        #expect(response.goods[0].name == "Apple")
        #expect(response.goods[1].name == "Banana")
    }
    
    @Test("Create goods from CSV use case success")
    func createGoodsFromCsvUseCaseSuccess() async throws {
        // Given
        let testGoods = [createTestGood(name: "Carrot")]
        var mockService = MockGoodService()
        mockService.getGoodsFromCsvResult = testGoods
        mockService.createGoodsResult = testGoods
        
        let useCase = GoodsUseCase(service: mockService)
        let csvContent = "name,price,quantity\nCarrot,1.50,10"
        let request = CreateGoodsFromCsvRequest(csvContent: csvContent, req: try createMockRequest())
        
        // When
        let response = try await useCase.createGoods(request)
        
        // Then
        #expect(mockService.getGoodsFromCsvCalled == true)
        #expect(mockService.createGoodsCalled == true)
        #expect(response.goods.count == 1)
        #expect(response.goods[0].name == "Carrot")
    }
    
    @Test("Get goods use case success")
    func getGoodsUseCaseSuccess() async throws {
        // Given
        let testGoods = [
            createTestGood(name: "Tomato"),
            createTestGood(name: "Potato"),
            createTestGood(name: "Onion")
        ]
        var mockService = MockGoodService()
        mockService.getGoodsResult = testGoods
        
        let useCase = GoodsUseCase(service: mockService)
        let request = GetGoodsRequest(req: try createMockRequest())
        
        // When
        let response = try await useCase.getGoods(request)
        
        // Then
        #expect(mockService.getGoodsCalled == true)
        #expect(response.goods.count == 3)
        #expect(response.goods.contains { $0.name == "Tomato" })
        #expect(response.goods.contains { $0.name == "Potato" })
        #expect(response.goods.contains { $0.name == "Onion" })
    }
    
    @Test("Create goods use case with empty list")
    func createGoodsUseCaseWithEmptyList() async throws {
        // Given
        var mockService = MockGoodService()
        mockService.createGoodsResult = []
        
        let useCase = GoodsUseCase(service: mockService)
        let request = CreateGoodsRequest(goods: [], req: try createMockRequest())
        
        // When
        let response = try await useCase.createGoods(request)
        
        // Then
        #expect(mockService.createGoodsCalled == true)
        #expect(response.goods.isEmpty)
    }
}
