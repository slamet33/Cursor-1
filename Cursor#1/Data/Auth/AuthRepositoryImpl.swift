import Foundation

final class AuthRepositoryImpl: AuthRepository {
    private let client: NetworkClient
    private let baseURL: URL

    init(client: NetworkClient = URLSessionNetworkClient(), baseURL: URL = URL(string: "https://api.escuelajs.co/api/v1")!) {
        self.client = client
        self.baseURL = baseURL
    }

    func login(email: String, password: String) async throws -> AuthTokens {
        let url = baseURL.appending(path: "auth/login")
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(LoginRequestDTO(email: email, password: password))
        let dto: LoginResponseDTO = try await client.send(request, decode: LoginResponseDTO.self)
        return dto.toDomain()
    }
}


