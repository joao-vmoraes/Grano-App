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
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Selecione seu método de preparo!")
                        .font(.body)
                        .padding(.leading, 10)
                        .foregroundStyle(.secondary)
                        .bold()
                    
                    VStack(spacing: 20) {
                        ForEach(Brew.brews) { brew in
                            NavigationLink {
                                BrewInfo(brew: brew)
                            } label: {
                                Brewlist(brew: brew)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Preparo")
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
