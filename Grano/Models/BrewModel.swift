//
//  BrewModel.swift
//  Grano
//
//  Created by Luísa Simões on 15/09/26.
//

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

    init(
        recomended: Bool = false,
        name: String,
        coffee: Int,
        water: Int,
        proportion: Double,
        steps: [Step],
        details: String? = nil,
        image: String? = nil
    ) {
        self.recomended = recomended
        self.name = name
        self.coffee = coffee
        self.water = water
        self.proportion = proportion
        self.steps = steps
        self.amount_steps = steps.count
        self.details = details
        self.image = image
    }
}
