//
//  BrewModel.swift
//  Grano
//
//  Created by João Vitor Moraes de Andrade on 22/09/26.
//

import Foundation
import SwiftData

@Model
class Brew {
    var recomended: Bool
    var name: String
    var coffee: Int
    var water: Int
    var proportion: Double
    var amount_steps: Int
    var steps: [Step]
    var details: String?
    var image: String?
    var isTemplate: Bool = true

    init(
        recomended: Bool = false,
        name: String,
        coffee: Int,
        water: Int,
        proportion: Double? = nil,   // opcional, mantido só por compatibilidade
        steps: [Step],
        details: String? = nil,
        image: String? = nil,
        isTemplate: Bool = true
    ) {
        self.recomended = recomended
        self.name = name
        self.coffee = coffee
        self.water = water
        self.proportion = Brew.ratio(coffee: coffee, water: water)
        self.steps = steps
        self.amount_steps = steps.count
        self.details = details
        self.image = image
        self.isTemplate = isTemplate
    }
}

// MARK: - Proporção
extension Brew {
    /// Proporção água/café de um Brew já existente
    var ratio: Double {
        Brew.ratio(coffee: coffee, water: water)
    }

    /// Texto no formato "1:15"
    var ratioText: String {
        Brew.ratioText(for: ratio)
    }

    /// Cálculo sem precisar de uma instância (usado na sheet)
    static func ratio(coffee: Int?, water: Int?) -> Double {
        guard let coffee, coffee > 0,
              let water, water > 0 else {
            return 0
        }
        return Double(water) / Double(coffee)
    }

    /// Formatação sem precisar de uma instância (usado na sheet)
    /// Se quiser manter com a casa decimal
//    static func ratioText(for ratio: Double) -> String {
//        guard ratio > 0 else { return "—" }
//
//        // Mostra inteiro quando for exato (1:15), senão uma casa decimal (1:16,7)
//        let rounded = (ratio * 10).rounded() / 10
//
//        if rounded == rounded.rounded() {
//            return "1:\(Int(rounded))"
//        } else {
//            return "1:" + rounded.formatted(
//                .number.precision(.fractionLength(1))
//            )
//        }
//    }
    
    /// Formatação sem precisar de uma instância (usado na sheet)
    static func ratioText(for ratio: Double) -> String {
        guard ratio > 0 else { return "—" }
        return "1:\(Int(ratio.rounded()))"
    }
}
