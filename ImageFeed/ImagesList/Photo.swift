import UIKit

final class ISO8601DateFormatterWrapper {
    static let shared = ISO8601DateFormatter()

    private init() {}
}

struct PhotoResult: Codable {
    let id: String
    let createdAt: String?
    let width: Int
    let height: Int
    let description: String?
    let urls: UrlsResult
    let likedByUser: Bool?
}

struct UrlsResult: Codable {
    let full: String
    let regular: String
    let small: String
    let thumb: String
}

struct Photo {
    let id: String
    let size: CGSize
    let createdAt: Date?
    let welcomeDescription: String?
    let thumbImageURL: String
    let largeImageURL: String
    let fullImageURL: String
    var isLiked: Bool
}

extension Photo {
    init(from result: PhotoResult) {
        self.id = result.id
        self.size = CGSize(width: result.width, height: result.height)

        self.createdAt = result.createdAt.flatMap {
            ISO8601DateFormatterWrapper.shared.date(from: $0)
        }

        self.welcomeDescription = result.description
        self.thumbImageURL = result.urls.thumb
        self.largeImageURL = result.urls.regular
        self.fullImageURL = result.urls.full
        self.isLiked = result.likedByUser ?? false
    }
}
