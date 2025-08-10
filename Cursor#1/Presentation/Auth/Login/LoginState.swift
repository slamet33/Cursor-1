import Foundation

enum LoginUIState: Equatable {
    case idle
    case loading
    case success(AuthTokens)
    case failure(String)
}


