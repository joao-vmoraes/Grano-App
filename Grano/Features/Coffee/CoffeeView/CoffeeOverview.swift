import SwiftData
import SwiftUI

struct CoffeeOverview: View {
    @Environment(\.modelContext) private var modelContext
    @State var showingAddCoffee = false
    @Query var coffees: [Coffee]

    init() {
        let font = UIFont.systemFont(ofSize: 34, weight: .bold)
        let descriptor =
        font.fontDescriptor.withDesign(.serif) ?? font.fontDescriptor
        UINavigationBar.appearance().largeTitleTextAttributes = [
            .font: UIFont(descriptor: descriptor, size: 34)
        ]
    }

    var body: some View {
        NavigationStack {
            List {
                HStack(spacing: 20) {
                    CupCard()
                        .containerRelativeFrame(.horizontal) { largura, _ in
                            largura * 0.45
                        }

                    ActiveBeanCard(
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
                    .containerRelativeFrame(.horizontal) { largura, _ in
                        largura * 0.45
                    }
                }
                .frame(height: 121)
                .listRowBackground(Color.clear)
                .listRowSeparator(.hidden)

                Section {
                    ForEach(coffees, id: \.self) { coffee in
                        NavigationLink {
                            CoffeeInfo(coffee: coffee)
                        } label: {
                            CoffeeList(coffee: coffee)
                        }
                        .contextMenu {
                            Button(role: .destructive) {
                                apagarCafe(coffee)
                            } label: {
                                Label("Apagar \(coffee.name)", systemImage: "trash")
                            }
                        }
                        .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                            Button(role: .destructive) {
                                apagarCafe(coffee)
                            } label: {
                                Label("Apagar", systemImage: "trash")
                            }
                        }                    }
                }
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
