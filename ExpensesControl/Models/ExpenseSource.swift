import Foundation

enum ExpenseSource: String, Codable, CaseIterable, Sendable {
    case manual
    case voice
    case receipt
}
