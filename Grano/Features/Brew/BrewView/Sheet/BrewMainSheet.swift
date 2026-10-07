//
//  BrewMainSheet.swift
//  Grano
//
//  Created by João Vitor Moraes de Andrade on 22/09/26.
//

import SwiftData
import SwiftUI

struct BrewMainSheet: View {
    @State private var page: Int = 1
    @State private var name: String = ""
    @State private var gram: Int?
    @State private var water: Int?
    @State private var steps: [Step] = []

    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    var onSave: () -> Void

    private var proportion: Double {
        guard let gram,
              gram > 0,
              let water,
              water > 0 else {
            return 0
        }

        return Double(water) / Double(gram)
    }

    private func salvarBrew() {
        let newBrew = Brew(
            recomended: false,
            name: name,
            coffee: gram ?? 0,
            water: water ?? 0,
            proportion: proportion,
            steps: steps
        )

        modelContext.insert(newBrew)

        do {
            try modelContext.save()
            onSave()
            dismiss()
        } catch {
            print("Erro ao salvar método: \(error)")
        }
    }

    var body: some View {
        NavigationStack {
            Group {
                switch page {
                case 1:
                    BrewNameAndProportion(
                        name: $name,
                        gram: $gram,
                        water: $water,
                        page: $page
                    )

                case 2:
                    BrewSteps(
                        steps: $steps,
                        page: $page
                    )

                case 3:
                    BrewSummary(
                        name: $name,
                        gram: $gram,
                        water: $water,
                        steps: $steps,
                        onSave: salvarBrew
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
    BrewMainSheet(
        onSave: {}
    )
}
