import Foundation

public protocol GetProductsUseCase {
    func execute() async throws -> [Product]
}

public final class DefaultGetProductsUseCase: GetProductsUseCase {
    private let repository: ProductRepository

    public init(repository: ProductRepository) {
        self.repository = repository
    }

    public func execute() async throws -> [Product] {
        try await repository.fetchProducts()
    }
}


