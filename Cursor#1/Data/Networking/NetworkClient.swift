import Foundation

struct HTTPError: LocalizedError, Equatable {
    let statusCode: Int
    let data: Data?
    var errorDescription: String? {
        let status = HTTPURLResponse.localizedString(forStatusCode: statusCode)
        if let body = bodyPreview { return "HTTP \(statusCode): \(status) — \(body)" }
        return "HTTP \(statusCode): \(status)"
    }
    var bodyPreview: String? {
        guard let data, let text = String(data: data, encoding: .utf8) else { return nil }
        return String(text.prefix(200))
    }
}

protocol NetworkClient {
    func send<T: Decodable>(_ request: URLRequest, decode: T.Type) async throws -> T
}

final class URLSessionNetworkClient: NetworkClient {
    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func send<T: Decodable>(_ request: URLRequest, decode: T.Type) async throws -> T {
        #if DEBUG
        print("➡️ [HTTP] \(request.httpMethod ?? "GET") \(request.url?.absoluteString ?? "<nil>")")
        #endif
        let (data, response) = try await session.data(for: request)
        guard let http = response as? HTTPURLResponse else { throw URLError(.badServerResponse) }
        guard 200..<300 ~= http.statusCode else {
            #if DEBUG
            let body = String(data: data, encoding: .utf8) ?? "<no body>"
            print("❌ [HTTP] \(http.statusCode) for \(request.url?.absoluteString ?? "<nil>") — body: \(body)")
            #endif
            throw HTTPError(statusCode: http.statusCode, data: data)
        }
        #if DEBUG
        print("✅ [HTTP] \(http.statusCode) for \(request.url?.absoluteString ?? "<nil>") — bytes: \(data.count)")
        #endif
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return try decoder.decode(T.self, from: data)
    }
}


