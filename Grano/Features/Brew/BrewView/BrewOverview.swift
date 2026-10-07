//
//  BrewOverview.swift
//  Grano
//
//  Created by Débora Lemos on 23/09/26.
//

import SwiftData
import SwiftUI
import TipKit

struct BrewOverview: View {
    @State private var selectedSegment: Int = 0
    @State private var showingBrewSheet: Bool = false

    @Query(sort: \Brew.name)
    private var brews: [Brew]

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
                .padding(.top, 8)
                .padding(.bottom, 2)

                if selectedSegment == 0 {
                    List {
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
                    Group {
                        if personalizedBrews.isEmpty {
                            ContentUnavailableView {
                                        Label(
                                            "Nenhum método adicionado",
                                            systemImage: "cup.and.saucer"
                                        )
                                    } description: {
                                        Text("Crie seu próprio método de preparo.")
                                    } actions: {
                                        Button {
                                            showingBrewSheet = true
                                        } label: {
                                            Label(
                                                "Adicionar preparo",
                                                systemImage: "plus"
                                            )
                                        }
                                        .buttonStyle(.borderedProminent)
                                        .controlSize(.large)
                                    }
//                                    .listRowBackground(Color.clear)
//                            .listRowSeparator(.hidden)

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
                    .popoverTip(AddPersonalizedBrewTip())
                }
            }
            .sheet(isPresented: $showingBrewSheet) {
                BrewMainSheet {
                    selectedSegment = 1
                }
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
