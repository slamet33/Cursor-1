import Foundation

public protocol ProductRepository {
    func fetchProducts() async throws -> [Product]
}


