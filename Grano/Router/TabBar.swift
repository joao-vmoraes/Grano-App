//
//  TabBar.swift
//  Grano
//
//  Created by João Vitor Moraes de Andrade on 25/09/26.
//

import SwiftUI

struct TabBar: View {
    var body: some View {
        TabView {
            Tab("Café", systemImage: "cup.and.saucer") {
                CoffeeOverview()
            }
            Tab("Preparo", systemImage: "timer") {
                BrewOverview()
            }
            Tab("Grão", systemImage: "bag") {
                BeanOverview()
            }
        }
    }
}

#Preview {
    TabBar()
}
