//
//  BrewSheet.swift
//  Grano
//
//  Created by João Vitor Moraes de Andrade on 22/09/26.
//

import SwiftData
import SwiftUI

struct CoffeeMainSheet: View {
    @State var otherIngredients: Bool = false
    @State var description: String = ""
    @State var name: String = ""
    @State var photo: String = ""
    @State var selectedBrew: Brew?
    @State var selectedBean: Bean?
    @State var cups: Int = 1
    @State var stars: Double = 3
    @State var page: Int = 1

    func salvarCoffee() {
        let coffee = Coffee(
            name: name,
            info: description,
            cup: cups,
            photo: "",
            stars: stars,
            bean: selectedBean!,
            brew: selectedBrew
        )

        do {
            modelContext.insert(coffee)

            try? modelContext.save()
        }
    }

    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        Group {
            switch page {
            case 1:
                CoffeeSheet1(page: $page, name: $name)
            case 2:
                CoffeeSheet2(
                    selectedBean: $selectedBean,
                    otherIngredients: $otherIngredients,
                    page: $page
                )
            case 3:
                CoffeeSheet3(selectedBrew: $selectedBrew, page: $page)
            case 4:
                CoffeeSheet4(
                    cups: $cups,
                    stars: $stars,
                    description: $description,
                    page: $page
                )
            case 5:
                CoffeeSheet5(photo: $photo, page: $page, onSave: salvarCoffee)
            case 6:
                EmptyView()
            default:
                EmptyView()
            }
        }
    }
}

#Preview {
    CoffeeMainSheet()
}
