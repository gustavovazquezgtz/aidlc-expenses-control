import SwiftUI
import SwiftData

@main
struct ExpensesControlApp: App {
    let container: ModelContainer

    init() {
        do {
            let container = try ModelContainer(for: Expense.self, Category.self)
            try CategorySeeder.seedIfNeeded(in: container.mainContext)
            self.container = container
        } catch {
            fatalError("No se pudo iniciar el almacenamiento: \(error)")
        }
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(container)
    }
}
