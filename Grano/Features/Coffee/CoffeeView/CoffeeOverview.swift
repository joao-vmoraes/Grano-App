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
                HStack(spacing: 20) {
                    CupCard()
                        .containerRelativeFrame(.horizontal) {
                            largura, _ in
                            largura * 0.45
                            //pega largura do container pai
                        }
                    
                    ActiveBeanCard( //isso vai mudar né está hardcorded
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
                    .containerRelativeFrame(.horizontal) {
                        largura, _ in
                        largura * 0.45
                        //pega largura do container pai
                    }

                }
                .frame(height: 121) // foi melhor definir uma altura comum e tornar dinamico a largura
                .listRowBackground(Color.clear)
                .listRowSeparator(.hidden)
                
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

#Preview {
    CoffeeOverview()
}


