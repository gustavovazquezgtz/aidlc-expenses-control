import XCTest
import SwiftData
@testable import ExpensesControl

private typealias Category = ExpensesControl.Category

@MainActor
final class ExpensesControlTests: XCTestCase {
    private func makeContext() throws -> ModelContext {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: Expense.self, Category.self, configurations: config)
        return ModelContext(container)
    }

    func testSaveAndFetchExpense() throws {
        let context = try makeContext()
        let category = Category(name: "Comida", icon: "fork.knife", isDefault: true)
        let date = Date(timeIntervalSince1970: 1_700_000_000)
        let expense = Expense(amount: Decimal(string: "100.50")!, tip: Decimal(string: "15.25")!,
                              date: date, note: "Cena", category: category, source: .voice)
        context.insert(expense)
        try context.save()

        let fetched = try context.fetch(FetchDescriptor<Expense>())
        XCTAssertEqual(fetched.count, 1)
        let e = try XCTUnwrap(fetched.first)
        XCTAssertEqual(e.amount, Decimal(string: "100.50")!)
        XCTAssertEqual(e.tip, Decimal(string: "15.25")!)
        XCTAssertEqual(e.date, date)
        XCTAssertEqual(e.category?.name, "Comida")
        XCTAssertEqual(e.source, .voice)
        XCTAssertEqual(e.total, Decimal(string: "115.75")!)
    }

    func testTipDefaultsToZero() {
        let e = Expense(amount: 10)
        XCTAssertEqual(e.tip, 0)
        XCTAssertEqual(e.total, 10)
    }

    func testSeedingIsIdempotent() throws {
        let context = try makeContext()
        try CategorySeeder.seedIfNeeded(in: context)
        try CategorySeeder.seedIfNeeded(in: context)
        let cats = try context.fetch(FetchDescriptor<Category>())
        XCTAssertEqual(cats.count, 9)
        XCTAssertEqual(Set(cats.map(\.name)).count, 9)
        XCTAssertTrue(cats.allSatisfy(\.isDefault))
    }

    func testDeletingCategoryNullifiesExpense() throws {
        let context = try makeContext()
        let category = Category(name: "Otros", icon: "ellipsis.circle")
        let expense = Expense(amount: 5, category: category)
        context.insert(expense)
        try context.save()
        context.delete(category)
        try context.save()
        let fetched = try context.fetch(FetchDescriptor<Expense>())
        XCTAssertEqual(fetched.count, 1)
        XCTAssertNil(fetched.first?.category)
    }
}
