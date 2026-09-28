//
//  CoffeeInfo.swift
//  Grano
//
//  Created by Luísa Simões on 15/09/26.
//

import SwiftData
import SwiftUI

struct CoffeeOverview: View {
    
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
                
                HStack(spacing: 15) {
                    CupCard()
                    ActiveBean(
                        bean : Bean(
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
                .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
                .listRowBackground(Color.clear)
                .listRowSeparator(.hidden)
                
//                    List {
                        Section {
                            ForEach (coffees, id: \.self) { coffee in
                                NavigationLink {
                                    CoffeeInfo(coffee: coffee)
                                } label: {
                                    CoffeeList(coffee: coffee)
                                }
                            }
                        }
                        .listSectionSpacing(.compact)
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
    }
//}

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
