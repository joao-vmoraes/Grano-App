
import SwiftData
import SwiftUI

struct CoffeeOverview: View {
    
    @Environment(\.modelContext) private var modelContext
    @State var showingAddCoffee = false
    
    @Query(sort: \Coffee.dateCreated, order: .reverse)
    private var coffees: [Coffee]
    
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
            Group {
                if coffees.isEmpty {
                    
                    ContentUnavailableView {
                        Label(
                            "Nenhum café registrado",
                            systemImage: "cup.and.saucer"
                        )
                    } description: {
                        Text("Adicione seu primeiro café!")
                    } actions: {
                        Button("Adicionar café",  systemImage: "plus") {
                            showingAddCoffee = true
                        }
                        .buttonStyle(.borderedProminent)
                        .controlSize(.large)
                    }
                    
                    .background(Color(.systemGroupedBackground))
                }

                else {
                    
                    List {
                        
                        HStack(spacing: 15) {
                            CupCard()
                                .containerRelativeFrame(.horizontal) { largura, _ in
                                    largura * 0.47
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
                                largura * 0.47
                            }
                        }
                        .frame(height: 121)
                        .listRowBackground(Color.clear)
                        .listRowSeparator(.hidden)
                        
                        if !todayCoffees.isEmpty {
                            Section("Hoje") {
                                coffeeRows(todayCoffees)
                            }
                        }
                        
                        if !thisWeekCoffees.isEmpty {
                            Section("Esta semana") {
                                coffeeRows(thisWeekCoffees)
                            }
                        }
                        
                        if !lastMonthCoffees.isEmpty {
                            Section("Mês passado") {
                                coffeeRows(lastMonthCoffees)
                            }
                        }
                        
                        if !olderCoffees.isEmpty {
                            Section("Anteriormente") {
                                coffeeRows(olderCoffees)
                            }
                        }
                    }
                    .listSectionSpacing(.compact)
                }
            }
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
    
    private var todayCoffees: [Coffee] {
        coffees.filter {
            Calendar.current.isDateInToday($0.dateCreated)
        }
    }
    
    
    private var thisWeekCoffees: [Coffee] {
        coffees.filter { coffee in
            
            let calendar = Calendar.current
            
            return calendar.isDate(
                coffee.dateCreated,
                equalTo: Date(),
                toGranularity: .weekOfYear
            )
            &&
            !calendar.isDateInToday(coffee.dateCreated)
        }
    }
    
    // MARK: - Cafés do mês passado
    
    private var lastMonthCoffees: [Coffee] {
        
        let calendar = Calendar.current
        
        guard let lastMonth = calendar.date(
            byAdding: .month,
            value: -1,
            to: Date()
        ) else {
            return []
        }
        
        return coffees.filter { coffee in
            
            let isLastMonth = calendar.isDate(
                coffee.dateCreated,
                equalTo: lastMonth,
                toGranularity: .month
            )
            
            // Se o café já pertence a "Esta semana",
            // ele continua em "Esta semana".
            let isThisWeek = calendar.isDate(
                coffee.dateCreated,
                equalTo: Date(),
                toGranularity: .weekOfYear
            )
            
            return isLastMonth && !isThisWeek
        }
    }
    
    // MARK: - Cafés anteriores
    
    private var olderCoffees: [Coffee] {
        
        let calendar = Calendar.current
        
        return coffees.filter { coffee in
            
            let isToday = calendar.isDateInToday(
                coffee.dateCreated
            )
            
            let isThisWeek = calendar.isDate(
                coffee.dateCreated,
                equalTo: Date(),
                toGranularity: .weekOfYear
            )
            
            guard let lastMonth = calendar.date(
                byAdding: .month,
                value: -1,
                to: Date()
            ) else {
                return false
            }
            
            let isLastMonth = calendar.isDate(
                coffee.dateCreated,
                equalTo: lastMonth,
                toGranularity: .month
            )
            
            return !isToday &&
                   !isThisWeek &&
                   !isLastMonth
        }
    }
    
    // MARK: - Linha do café
    
    @ViewBuilder
    private func coffeeRows(_ coffees: [Coffee]) -> some View {
        
        ForEach(coffees) { coffee in
            
            NavigationLink {
                CoffeeInfo(coffee: coffee)
            } label: {
                CoffeeList(coffee: coffee)
            }
            
            .contextMenu {
                Button(role: .destructive) {
                    apagarCafe(coffee)
                } label: {
                    Label(
                        "Apagar \(coffee.name)",
                        systemImage: "trash"
                    )
                }
            }
            
            .swipeActions(
                edge: .trailing,
                allowsFullSwipe: false
            ) {
                Button(role: .destructive) {
                    apagarCafe(coffee)
                } label: {
                    Label(
                        "Apagar",
                        systemImage: "trash"
                    )
                }
            }
        }
    }
    
    // MARK: - Apagar
    
    private func apagarCafe(_ coffee: Coffee) {
        withAnimation {
            modelContext.delete(coffee)
        }
    }
}

#Preview {
    CoffeeOverview()
}


