import Foundation
import SwiftData

@Model
final class StoredCredentials {
    @Attribute(.unique) var id: String
    var accessToken: String
    var refreshToken: String
    var createdAt: Date

    init(accessToken: String, refreshToken: String, createdAt: Date = .now) {
        self.id = "singleton"
        self.accessToken = accessToken
        self.refreshToken = refreshToken
        self.createdAt = createdAt
    }
}


