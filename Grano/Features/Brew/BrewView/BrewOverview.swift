//
//  BrewOverview.swift
//  Grano
//
//  Created by Débora Lemos on 23/09/26.
//

import SwiftData
import SwiftUI

struct BrewOverview: View {
    @State private var selectedSegment: Int = 0
    @State private var showingBrewSheet: Bool = false

    @Query(sort: \Brew.name)
    private var brews: [Brew]
    
    private var recomendedBrews: [Brew] {
        brews.filter{ $0.recomended }
    }
    
    private var personalizedBrews: [Brew] {
        brews.filter { !$0.recomended }
    }
    

    init() {
        let font = UIFont.systemFont(ofSize: 34, weight: .bold)
        let descriptor = font.fontDescriptor.withDesign(.serif) ?? font.fontDescriptor

        UINavigationBar.appearance().largeTitleTextAttributes = [
            .font: UIFont(descriptor: descriptor, size: 34)
        ]
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                Picker("Tipo de preparo", selection: $selectedSegment) {
                    Text("Recomendados")
                        .tag(0)

                    Text("Personalizados")
                        .tag(1)
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                .padding(.bottom, 10)

                if selectedSegment == 0 {
                    List {
                        Text("Selecione seu método de preparo!")
                            .font(.system(size: 20))
                            .foregroundStyle(.secondary)
                            .listRowInsets(
                                EdgeInsets(
                                    top: 0,
                                    leading: 0,
                                    bottom: 0,
                                    trailing: 0
                                )
                            )
                            .listRowBackground(Color.clear)
                            .listRowSeparator(.hidden)

                        Section {
                            ForEach(Brew.brews) { brew in
                                NavigationLink {
                                    BrewInfo(brew: brew)
                                } label: {
                                    BrewList(brew: brew)
                                }
                                .buttonStyle(.plain)
                                .listRowInsets(
                                    EdgeInsets(
                                        top: 0,
                                        leading: 0,
                                        bottom: 0,
                                        trailing: 10
                                    )
                                )
                            }
                        }
                    }
                    .listSectionSpacing(.compact)
                    .scrollContentBackground(.hidden)

                } else {
                    List {
                        if personalizedBrews.isEmpty {
                            ContentUnavailableView(
                                "Nenhum método personalizado",
                                systemImage: "cup.and.saucer",
                                description: Text(
                                    "Crie seu próprio método de preparo."
                                )
                            )
                            .listRowBackground(Color.clear)
                            .listRowSeparator(.hidden)
                        } else {
                            Section {
                                ForEach(personalizedBrews) { brew in
                                    NavigationLink {
                                        BrewInfo(brew: brew)
                                    } label: {
                                        BrewList(brew: brew)
                                    }
                                    .buttonStyle(.plain)
                                    .listRowInsets(
                                        EdgeInsets(
                                            top: 0,
                                            leading: 0,
                                            bottom: 0,
                                            trailing: 10
                                        )
                                    )
                                }
                            }
                        }
                    }
                    .listSectionSpacing(.compact)
                    .scrollContentBackground(.hidden)
                }
            }
            .navigationTitle("Preparo")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingBrewSheet = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingBrewSheet) {
                BrewMainSheet()
            }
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
