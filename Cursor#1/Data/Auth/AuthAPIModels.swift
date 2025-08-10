import Foundation

struct LoginRequestDTO: Encodable {
    let email: String
    let password: String
}

struct LoginResponseDTO: Decodable {
    let accessToken: String
    let refreshToken: String
}

extension LoginResponseDTO {
    func toDomain() -> AuthTokens { AuthTokens(accessToken: accessToken, refreshToken: refreshToken) }
}


