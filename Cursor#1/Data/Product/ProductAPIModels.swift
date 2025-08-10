import Foundation

struct ProductDTO: Decodable {
    let id: Int
    let title: String
    let price: Double
    let description: String
    let images: [String]

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(Int.self, forKey: .id)
        title = try container.decode(String.self, forKey: .title)
        // price can be a number or a string in this API; decode defensively
        if let number = try? container.decode(Double.self, forKey: .price) {
            price = number
        } else if let string = try? container.decode(String.self, forKey: .price), let number = Double(string) {
            price = number
        } else {
            price = 0
        }
        description = (try? container.decode(String.self, forKey: .description)) ?? ""
        images = (try? container.decode([String].self, forKey: .images)) ?? []
    }

    private enum CodingKeys: String, CodingKey {
        case id, title, price, description, images
    }
}

extension ProductDTO {
    func toDomain() -> Product {
        let urls = images.compactMap { URL(string: $0) }
        return Product(id: id, title: title, price: price, description: description, imageURLs: urls)
    }
}


