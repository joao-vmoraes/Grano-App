import SwiftData
import SwiftUI

import SwiftData
import SwiftUI

struct CoffeeOverview: View {
    @Environment(\.modelContext) private var modelContext
    @State var showingAddCoffee = false
    @State private var coffeeToDelete: Coffee?
    @Query var coffees: [Coffee]

    init() {
        let font = UIFont.systemFont(ofSize: 34, weight: .bold)
        let descriptor = font.fontDescriptor.withDesign(.serif) ?? font.fontDescriptor
        UINavigationBar.appearance().largeTitleTextAttributes = [
            .font: UIFont(descriptor: descriptor, size: 34)
        ]
    }

    var body: some View {
        NavigationStack {
            List {
                HStack(spacing: 10) {
                    CupCard()
                    ActiveBean(
                        bean: Bean(
                            name: "Morango chocolatado",
                            brand: "Versado",
                            info: "Muito top",
                            initialGram: 200,
                            currentGram: 130,
                            roast: "Média",
                            grind: "Moído",
                            notes: ["Chocolate", "Rosas"]
                        )
                    )
                }
                .listRowBackground(Color.clear)
                .listRowSeparator(.hidden)

                Section {
                    ForEach(coffees) { coffee in
                        NavigationLink {
                            CoffeeInfo(coffee: coffee)
                        } label: {
                            CoffeeList(coffee: coffee)
                        }
                        .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                            Button(role: .destructive) {
                                coffeeToDelete = coffee
                            } label: {
                                Label("Apagar", systemImage: "trash")
                            }
                        }
                        .contextMenu {
                            Button(role: .destructive) {
                                coffeeToDelete = coffee
                            } label: {
                                Label("Apagar \(coffee.name)", systemImage: "trash")
                            }
                        }
                    }
                }
            }
            .confirmationDialog(
                "Apagar \(coffeeToDelete?.name ?? "café")?",
                isPresented: Binding(
                    get: { coffeeToDelete != nil },
                    set: { if !$0 { coffeeToDelete = nil } }
                ),
                titleVisibility: .visible
            ) {
                Button("Apagar", role: .destructive) {
                    if let coffee = coffeeToDelete {
                        apagarCafe(coffee)
                    }
                    coffeeToDelete = nil
                }
                Button("Cancelar", role: .cancel) {
                    coffeeToDelete = nil
                }
            } message: {
                Text("Essa ação não pode ser desfeita.")
            }
            .listSectionSpacing(.compact)
            .navigationTitle("Cafés")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showingAddCoffee = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddCoffee) {
                CoffeeMainSheet()
            }
        }
    }

    private func apagarCafe(_ coffee: Coffee) {
        withAnimation {
            modelContext.delete(coffee)
        }
    }
}

#Preview {
    CoffeeOverview()
}

extension Coffee {
    static var coffees: [Coffee] = [
        Coffee (
        name: "Espresso",
        info: "skbcdwjf",
        cup : 2,
        photo: "coffeeBean",
        stars: 2.5,
        bean: Bean(
            name: "Bolo de Chocolate",
            brand: "Versado",
            info: "coffeeBean",
            initialGram: 200,
            currentGram: 200,
            roast: "Média",
            grind: "Em Grão",
            notes: ["Achocolatado"])
    ),
        Coffee(
        name: "Espresso2",
        info: "skbcdwjf",
        cup : 2,
        photo: "coffeeBean",
        stars: 2.5,
        bean: Bean(
            name: "Bolo de Chocolate",
            brand: "Versado",
            info: "coffeeBean",
            initialGram: 200,
            currentGram: 200,
            roast: "Média",
            grind: "Em Grão",
            notes: ["Achocolatado"])
    ),
        Coffee(
        name: "Espresso3",
        info: "skbcdwjf",
        cup : 2,
        photo: "coffeeBean",
        stars: 2.5,
        bean: Bean(
            name: "Bolo de Chocolate",
            brand: "Versado",
            info: "coffeeBean",
            initialGram: 200,
            currentGram: 200,
            roast: "Média",
            grind: "Em Grão",
            notes: ["Achocolatado"])
    ),
    ]
}
