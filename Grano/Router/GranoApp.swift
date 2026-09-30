//
//  GranoApp.swift
//  Grano
//
//  Created by João Vitor Moraes de Andrade on 11/09/26.
//

import SwiftData
import SwiftUI

@main
struct GranoApp: App {
    var body: some Scene {
        WindowGroup {
            TabBar()
        }
        .modelContainer(for: [
                Bean.self,
                Brew.self,
                Coffee.self
            ]
        )
    }
}
