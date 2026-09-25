//
//  tabBar.swift
//  Grano
//
//  Created by João vitor moraes de andrade on 25/09/26.
//

import SwiftUI

struct tabBar: View {
    var body: some View {
        TabView {
            BeanInfo()
                .tabItem {
                    Label("Bean", systemImage: "list.dash")
                }

            BrewOverview()
                .tabItem {
                    Label("Brew", systemImage: "square.and.pencil")
                }

            CoffeeOverview()
                .tabItem {
                    Label("Coffee", systemImage: "square.and.pencil")
                }

        }
    }
}

#Preview {
    tabBar()
}
