import Foundation
import SwiftData

enum CategorySeeder {
    static let defaults: [(name: String, icon: String)] = [
        ("Comida", "fork.knife"),
        ("Gasolina", "fuelpump"),
        ("Servicios", "doc.text"),
        ("Transporte", "bus"),
        ("Salud", "cross.case"),
        ("Entretenimiento", "film"),
        ("Compras", "bag"),
        ("Hogar", "house"),
        ("Otros", "ellipsis.circle"),
    ]

    /// Inserts missing default categories by name. Safe to call repeatedly.
    @MainActor
    static func seedIfNeeded(in context: ModelContext) throws {
        let existing = try context.fetch(FetchDescriptor<Category>(predicate: #Predicate { $0.isDefault }))
        let names = Set(existing.map(\.name))
        for item in defaults where !names.contains(item.name) {
            context.insert(Category(name: item.name, icon: item.icon, isDefault: true))
        }
        try context.save()
    }
}
