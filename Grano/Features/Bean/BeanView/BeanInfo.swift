//
//  BeanInfo.swift
//  Grano
//
//  Created by Luísa Simões on 15/09/26.
//

import SwiftUI
import SwiftData

struct BeanInfo: View {
    init() {
        let font = UIFont.systemFont(ofSize: 34, weight: .bold)
        let descriptor =
            font.fontDescriptor.withDesign(.serif) ?? font.fontDescriptor

        UINavigationBar.appearance().largeTitleTextAttributes = [
            .font: UIFont(descriptor: descriptor, size: 34)
        ]
    }
    
    var coffees: [Coffee] = [
        Coffee(name: "ads", photo: nil, stars: 4, bean: Bean(
            name: "fala",
            brand: "pro",
            info: "teu",
            initialGram: 1,
            currentGram: 2,
            roast: "pai",
            grind: "que",
            notes: ["eu", "nao", "quero", "dinheiro"]
        ))
    ]
    var beans: [Bean] = [
        Bean(
            name: "fala",
            brand: "pro",
            info: "teu",
            initialGram: 1,
            currentGram: 2,
            roast: "pai",
            grind: "que",
            notes: ["eu", "nao", "quero", "dinheiro"]
        ),
        Bean(
            name: "fala",
            brand: "pro",
            info: "teu",
            initialGram: 1,
            currentGram: 2,
            roast: "pai",
            grind: "que",
            notes: ["eu", "nao", "quero", "dinheiro"]
        ),
        Bean(
            name: "fala",
            brand: "pro",
            info: "teu",
            initialGram: 1,
            currentGram: 2,
            roast: "pai",
            grind: "que",
            notes: ["eu", "nao", "quero", "dinheiro"]
        ),
        Bean(
            name: "fala",
            brand: "pro",
            info: "teu",
            initialGram: 1,
            currentGram: 2,
            roast: "pai",
            grind: "que",
            notes: ["eu", "nao", "quero", "dinheiro"]
        ),
    ]
    
    
    
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 40) {

                    VStack(alignment: .leading, spacing: 16) {

                        if let coffe = coffees.last {
                            Text("Grão Atual")
                                .font(.title2)
                                .fontDesign(.serif)
                                .fontWeight(.semibold)
                            Section{
                                NavigationLink(destination: {
                                    BeanOverview(bean: coffe.bean)
                                }, label: {
                                    MainBean(bean: coffe.bean)
                                })
                            }
                        }
                    }

                    Section("Seu Estoque") {
                        ScrollView(.horizontal) {
                            HStack(spacing: 20) {
                                ForEach(beans, id: \.self) { bean in
                                    NavigationLink {
                                        BeanOverview(bean: bean)
                                    } label: {
                                        AllBeansCard()
                                    }

                                }
                            }
                        }
                    }


                }
                .padding(.horizontal, 32)
                .padding(.top, 20)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Grãos")
        }
    }
}

#Preview {
    BeanInfo()
}
