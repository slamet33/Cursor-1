import Foundation

public protocol LoginUseCase {
    func execute(email: String, password: String) async throws -> AuthTokens
}

public final class DefaultLoginUseCase: LoginUseCase {
    private let repository: AuthRepository

    public init(repository: AuthRepository) {
        self.repository = repository
    }

    public func execute(email: String, password: String) async throws -> AuthTokens {
        try await repository.login(email: email, password: password)
    }
}


