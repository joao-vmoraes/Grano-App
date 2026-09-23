//
//  GranoApp.swift
//  Grano
//
//  Created by João vitor moraes de andrade on 11/09/26.
//

import SwiftUI

@main
struct GranoApp: App {
    var body: some Scene {
        WindowGroup {
            StepTimerView(steps: Step.V60)
        }
    }
}
