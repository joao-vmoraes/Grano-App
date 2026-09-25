//
//  GranoApp.swift
//  Grano
//
//  Created by João vitor moraes de andrade on 11/09/26.
//

import SwiftUI
import SwiftData

@main
struct GranoApp: App {
    var body: some Scene {
        WindowGroup {
        CoffeeMainSheet()
        }
        .modelContainer(for: [Bean.self, Brew.self, Coffee.self])
    }
}
