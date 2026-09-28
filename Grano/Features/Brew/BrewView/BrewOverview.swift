//
//  BrewOverview.swift
//  Grano
//
//  Created by Débora Lemos on 23/09/26.
//

import SwiftUI

struct BrewOverview: View {
    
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
                Text("Selecione seu método de preparo!")
                    .font(.system(size: 20))
                    .foregroundStyle(.secondary)
                    .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
                    .listRowBackground(Color.clear)
                    .listRowSeparator(.hidden)

                Section {
                    ForEach(Brew.brews) { brew in
                        NavigationLink {
                            BrewInfo(brew: brew)
                        } label: {
                            Brewlist(brew: brew)
                        }
                        .buttonStyle(.plain)
                        .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 10))
                    }
                }
               
                
            }
            .listSectionSpacing(.compact)
            .navigationTitle("Preparo")
            .scrollContentBackground(.hidden)
            .background(
                Color(.systemGroupedBackground)
                    .ignoresSafeArea()
            )
        }
    }
}

#Preview {
    BrewOverview()
}
