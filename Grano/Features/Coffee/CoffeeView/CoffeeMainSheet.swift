//
//  BrewSheet.swift
//  Grano
//
//  Created by João vitor moraes de andrade on 22/09/26.
//

import SwiftUI

struct CoffeeMainSheet: View {
    @State var page: Int = 1
    @State private var mostrarSheet: Bool = true
    @State var name: String = ""
    @State var selectedBean: Bean?
    @State var otherIngredients: Bool = false
    @State var selectedBrew: Brew?

    var body: some View {
        Button("Abrir Sheet") {
            mostrarSheet = true
        }
        .sheet(isPresented: $mostrarSheet) {
            switch page {
            case 1:
                CoffeeSheet1(name: $name)
            case 2:
                CoffeeSheet2(
                    selectedBean: $selectedBean,
                    otherIngredients: $otherIngredients
                )
            case 3:
                CoffeeSheet3(selectedBrew: $selectedBrew)
            case 4:
                CoffeeSheet4()
            case 5:
                CoffeeSheet5()
            default:
                CoffeeSheet1(name: $name)
            }
        }

    }

}

#Preview {
    CoffeeMainSheet()
}
