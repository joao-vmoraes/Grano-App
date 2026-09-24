//
//  BeansList.swift
//  Grano
//
//  Created by João vitor moraes de andrade on 23/09/26.
//

import SwiftUI

struct BeansList: View {
    init() {
        let font = UIFont.systemFont(ofSize: 34, weight: .bold)
        let descriptor = font.fontDescriptor.withDesign(.serif) ?? font.fontDescriptor

        UINavigationBar.appearance().largeTitleTextAttributes = [
            .font: UIFont(descriptor: descriptor, size: 34)
        ]
    }

    var body: some View {

        NavigationStack{

            Text("sds")

                .navigationTitle("Grãos")
                .navigationBarTitleDisplayMode(.large)

        }

    }
}

#Preview {
    BeansList()
}
