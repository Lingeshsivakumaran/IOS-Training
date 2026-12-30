import Foundation

/// One to-do item. Codable so it can be saved as JSON in UserDefaults.
struct TodoItem: Identifiable, Codable, Equatable {
    var id = UUID()
    var title: String
    var isCompleted: Bool = false
    var createdAt = Date()
}
