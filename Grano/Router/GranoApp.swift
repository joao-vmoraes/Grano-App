//
//  GranoApp.swift
//  Grano
//
//  Created by João Vitor Moraes de Andrade on 11/09/26.
//

import SwiftData
import SwiftUI
import TipKit

@main
struct GranoApp: App {
    var body: some Scene {
        WindowGroup {
            TabBar()
                .task {
                    try? Tips.configure()
                }
        }
        .modelContainer(for: [
            Bean.self,
            Brew.self,
            Coffee.self
        ])
    }
}
