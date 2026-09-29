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
            Tab("Coffee", systemImage: "cup.and.saucer") {
                CoffeeOverview()
            }
            Tab("Brew", systemImage: "timer") {
                BrewOverview()
            }
            Tab("Bean", systemImage: "bag") {
                BeanOverview()
            }
        }
    }
}

#Preview {
    TabBar()
}
