import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            placeholder("Gastos", systemImage: "list.bullet")
            placeholder("Dashboard", systemImage: "chart.pie")
            placeholder("Finanzas", systemImage: "banknote")
        }
    }

    private func placeholder(_ title: String, systemImage: String) -> some View {
        NavigationStack {
            Text("Próximamente")
                .foregroundStyle(.secondary)
                .navigationTitle(title)
        }
        .tabItem { Label(title, systemImage: systemImage) }
    }
}

#Preview { ContentView() }
