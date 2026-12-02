import Foundation
import SwiftData

@Model
final class Expense {
    var id: UUID = UUID()
    var amount: Decimal = 0
    var tip: Decimal = 0
    var date: Date = Date()
    var note: String = ""
    var category: Category?
    var sourceRaw: String = ExpenseSource.manual.rawValue
    var createdAt: Date = Date()

    var source: ExpenseSource {
        get { ExpenseSource(rawValue: sourceRaw) ?? .manual }
        set { sourceRaw = newValue.rawValue }
    }

    var total: Decimal { amount + tip }

    init(
        id: UUID = UUID(),
        amount: Decimal,
        tip: Decimal = 0,
        date: Date = Date(),
        note: String = "",
        category: Category? = nil,
        source: ExpenseSource = .manual,
        createdAt: Date = Date()
    ) {
        self.id = id
        self.amount = amount
        self.tip = tip
        self.date = date
        self.note = note
        self.category = category
        self.sourceRaw = source.rawValue
        self.createdAt = createdAt
    }
}
