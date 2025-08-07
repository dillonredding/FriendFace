import Foundation

struct Friend: Codable, Hashable, Identifiable {
    var id: UUID
    var name: String
}
