//
//  BeanInfo.swift
//  Grano
//
//  Created by Luísa Simões on 15/09/26.
//

import SwiftData
import SwiftUI
import TipKit

struct BeanOverview: View {
    init() {
        let font = UIFont.systemFont(ofSize: 34, weight: .bold)
        let descriptor =
            font.fontDescriptor.withDesign(.serif) ?? font.fontDescriptor

        UINavigationBar.appearance().largeTitleTextAttributes = [
            .font: UIFont(descriptor: descriptor, size: 34)
        ]
    }
    
    @Query var coffees: [Coffee]
    @Query var beans: [Bean]
    private let addBeanTip = AddBeanTip()
    
    @State var showSheet = false
    
    var body: some View {
        NavigationStack {
            Group {
                if beans.isEmpty {
                    ContentUnavailableView {
                        Label(
                            "Nenhum grão foi registrado",
                            systemImage: "bag"
                        )
                    } description: {
                        Text("Adicione seu primeiro grão!")
                    } actions: {
                        Button {
                            showSheet = true
                        } label: {
                            Label("Adicionar grão", systemImage: "plus")
                            
                                                        }
                        .buttonStyle(.borderedProminent)
                        .controlSize(.large)
                        .popoverTip(addBeanTip)
                    }
                }
                else {
                    ScrollView {
                        VStack(alignment: .leading) {
                            
                            VStack(alignment: .leading, spacing: 16) {
                                
                                if let coffe = coffees.last {
                                    Text("Grão Atual")
                                        .font(.title2)
                                        .fontDesign(.serif)
                                        .fontWeight(.semibold)
                                    Section{
                                        NavigationLink(destination: {
                                            BeanInfo(bean: coffe.bean)
                                        }, label: {
                                            MainBean(bean: coffe.bean)
                                        })
                                    }
                                }
                            }
                            .padding(.bottom, 20)
                            
                            Section(header: Text("Seu Estoque")
                                .font(.title2)
                                .foregroundStyle(.black)
                                .fontDesign(.serif)
                                .fontWeight(.semibold)
                                .padding(.bottom, 10)

                            ) {
                                ScrollView(.vertical) {
                                    LazyVGrid(columns: Array(repeating: .init(.flexible(), spacing: 16.0), count: 2), spacing: 16.0) {
                                        ForEach(beans, id: \.self) { bean in
                                            NavigationLink{
                                                BeanInfo(bean: bean)
                                            }label: {
                                                AllBeansCard(bean: bean)
                                            }
                                        }
                                    }
                                }
                            }
                        }
                        .padding(.horizontal, 32)
                        .padding(.top, 20)
                    }
                }
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Grãos")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: {
                        showSheet = true
                    }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showSheet) {
                BeanMainSheet()
            }
        }
    }
}

#Preview {
    BeanOverview()
}
