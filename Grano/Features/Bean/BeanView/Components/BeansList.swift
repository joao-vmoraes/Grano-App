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

    @Query var beans: [Bean]
    @Query var coffees: [Coffee]

    var body: some View {

        NavigationStack {

            if let coffe = coffees.last {
                Section("Grão Atual"){
                    MainBean(bean: coffe.bean)
                }
            }
            
            Section("Seu Estoque"){
                ScrollView(.horizontal) {
                    EmptyView()
                }
            }
            EmptyView()
            

            .navigationTitle("Grãos")
                .navigationBarTitleDisplayMode(.large)

        }

    }
}

#Preview {
    BeansList()
}
