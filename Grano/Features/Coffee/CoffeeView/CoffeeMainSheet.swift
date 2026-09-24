//
//  BrewSheet.swift
//  Grano
//
//  Created by João vitor moraes de andrade on 22/09/26.
//

import SwiftUI
import SwiftData

struct CoffeeMainSheet: View {
    @State private var mostrarSheet: Bool = true
    @State var otherIngredients: Bool = false
    @State var description: String = ""
    @State var name: String = ""
    @State var photo: String = ""
    @State var selectedBrew: Brew?
    @State var selectedBean: Bean?
    @State var cups: Int = 1
    @State var stars: Double = 3
    @State var page: Int = 1
    
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        Button("Abrir Sheet") {
            mostrarSheet = true
        }
        .sheet(isPresented: $mostrarSheet) {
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
                CoffeeSheet5(photo: $photo, page: $page)
            case 6:
                EmptyView()
                    .onAppear() {
                        let newCoffee = Coffee(name: name, info: description, cup: cups, photo: photo, stars: stars, bean: selectedBean!)
                        
                        modelContext.insert(newCoffee)
                        
                        mostrarSheet = false
                    }
            default:
                EmptyView()
                    .onAppear() {
                        mostrarSheet = false
                    }
            }
        }

    }

}

#Preview {
    CoffeeMainSheet()
}
