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
    @State var selectedGram: Int = 13
    @State var selectedIngredients: Set<String> = []
    @State var selectedWater: Int = 200
    @State var brewName: String? = nil

    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    func salvarCoffee() {
        guard let selectedBean else { return }

            var brewUtilizado: Brew?

            if let brew = selectedBrew {
                let copia = Brew(
                    recomended: brew.recomended,
                    name: brew.name,
                    coffee: selectedGram,
                    water: selectedWater,
                    proportion: brew.proportion,
                    steps: brew.steps.map { step in
                        Step(
                            name: step.name,
                            timer: step.timer,
                            info: step.info
                        )
                    },
                    image: brew.image
                )
                copia.isTemplate = false
                brewUtilizado = copia
            }

        // Salvar café
        let coffee = Coffee(
            name: name,
            info: description,
            cup: cups,
            photo: nil,
            ingredients: selectedIngredients.sorted(),
            photoData: photoData,
            stars: stars,
            bean: selectedBean,
            brew: brewUtilizado
        )

        // Lógica de retirar do grão a quantidade utilizada
        coffee.bean.currentGram -= selectedGram

        if coffee.bean.currentGram < 0 {
            coffee.bean.currentGram = 0
        }

        modelContext.insert(coffee)
        try? modelContext.save()

        // Limpa para o próximo registro
        photoData = nil
        name = ""
        description = ""
    }

    var body: some View {
        NavigationStack {
            Group {
                switch page {
                case 1:
                    CoffeeName(
                        page: $page,
                        name: $name
                    )

                case 2:
                    CoffeeBean(
                        selectedBean: $selectedBean,
                        otherIngredients: $otherIngredients,
                        selectedIngredients: $selectedIngredients,
                        page: $page
                    )

                case 3:
                    CoffeeBrew(
                        selectedBrew: $selectedBrew,
                        page: $page,
                        selectedGram: $selectedGram,
                        selectedWater: $selectedWater,
                        brewName: $brewName
                    )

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
            .toolbar {
                if page > 1 {
                    ToolbarItem(placement: .topBarLeading) {
                        Button {
                            page -= 1
                        } label: {
                            Image(systemName: "chevron.left")
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    CoffeeMainSheet()
}
