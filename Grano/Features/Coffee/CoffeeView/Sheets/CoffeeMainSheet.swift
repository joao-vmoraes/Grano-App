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
    @State var photoData: Data?
    @State var selectedBrew: Brew?
    @State var selectedBean: Bean?
    @State var cups: Int = 1
    @State var stars: Double = 3
    @State var page: Int = 1
    @State var selectedIngredients: Set<String> = []


    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    func salvarCoffee() {
        guard let selectedBean else { return }

        let coffee = Coffee(
            name: name,
            info: description,
            cup: cups,
            photo: nil,
            ingredients: selectedIngredients.sorted(),
            photoData: photoData,
            stars: stars,
            bean: selectedBean,
            brew: selectedBrew
        )

        modelContext.insert(coffee)
        try? modelContext.save()

        // limpa para o próximo registro
        photoData = nil
        name = ""
        description = ""
    }

    var body: some View {
        Group {
            switch page {
            case 1:
                CoffeeName(page: $page, name: $name)
            case 2:
                CoffeeBean(
                    selectedBean: $selectedBean,
                    otherIngredients: $otherIngredients,
                    selectedIngredients: $selectedIngredients,
                    page: $page
                )
            case 3:
                CoffeeBrew(selectedBrew: $selectedBrew, page: $page, teste: "")
            case 4:
                CoffeeRating(
                    cups: $cups,
                    stars: $stars,
                    description: $description,
                    page: $page
                )
            case 5:
                CoffeePhoto(
                    photo: $photo,
                    page: $page,
                    photoData: $photoData,
                    onSave: salvarCoffee
                )
            default:
                EmptyView()
            }
        }
    }
}

#Preview {
    CoffeeMainSheet()
}
