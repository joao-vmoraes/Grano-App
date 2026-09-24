//
//  BeansList.swift
//  Grano
//
//  Created by João vitor moraes de andrade on 23/09/26.
//

import SwiftData
import SwiftUI

struct BeansList: View {
    init() {
        let font = UIFont.systemFont(ofSize: 34, weight: .bold)
        let descriptor =
            font.fontDescriptor.withDesign(.serif) ?? font.fontDescriptor

        UINavigationBar.appearance().largeTitleTextAttributes = [
            .font: UIFont(descriptor: descriptor, size: 34)
        ]
    }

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

    var body: some View {

        NavigationStack {

            if let coffe = coffees.last {
                Section("Grão Atual") {
                    NavigationLink(destination: {
                        CoffeeMainSheet()
                    }, label: {
                        MainBean(bean: coffe.bean)
                    })
                }
            }

            Section("Seu Estoque") {
                ScrollView(.horizontal) {
                    HStack(spacing: 20) {
                        ForEach(beans, id: \.self) { bean in
                            AllBeansCard()
                        }
                    }
                }
            }
            
            Spacer()

                .navigationTitle("Grãos")
                .navigationBarTitleDisplayMode(.large)

        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground).ignoresSafeArea())

    }
}

#Preview {
    BeansList()
}
