import Foundation

final class ProductRepositoryImpl: ProductRepository {
    private let client: NetworkClient
    private let baseURL: URL

    init(client: NetworkClient = URLSessionNetworkClient(), baseURL: URL = URL(string: "https://api.escuelajs.co/api/v1")!) {
        self.client = client
        self.baseURL = baseURL
    }

    func fetchProducts() async throws -> [Product] {
        // Endpoint in docs doesn't require trailing slash; build robustly
        var url = baseURL.appending(path: "products")
        // Defensive: ensure trailing slash is not duplicated
        if url.absoluteString.hasSuffix("//") { url.deleteLastPathComponent() }
        let request = URLRequest(url: url)
        let dtos: [ProductDTO] = try await client.send(request, decode: [ProductDTO].self)
        return dtos.map { $0.toDomain() }
    }
}


