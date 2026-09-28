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
            CoffeeOverview()
                .tabItem {
                    Label("Coffee", systemImage: "cup.and.saucer")
                }
            BrewOverview()
                .tabItem {
                    Label("Brew", systemImage: "timer")
                }
            BeanInfo()
                .tabItem {
                    Label("Bean", systemImage: "bag")
                }
            

        }
    }
}

#Preview {
    tabBar()
}
