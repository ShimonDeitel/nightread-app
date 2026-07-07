import Foundation

struct Entry: Identifiable, Codable, Equatable {
    var id: UUID = UUID()
    var date: Date
    var bookTitle: String
    var pagesRead: Int
    var rating: Int
}
