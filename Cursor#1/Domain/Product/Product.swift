import Foundation

public struct Product: Identifiable, Equatable, Sendable {
    public let id: Int
    public let title: String
    public let price: Double
    public let description: String
    public let imageURLs: [URL]

    public init(id: Int, title: String, price: Double, description: String, imageURLs: [URL]) {
        self.id = id
        self.title = title
        self.price = price
        self.description = description
        self.imageURLs = imageURLs
    }
}


