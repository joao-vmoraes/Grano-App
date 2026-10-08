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
        proportion: Double,
        steps: [Step],
        details: String? = nil,
        image: String? = nil,
        isTemplate: Bool = true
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
    static func ratioText(for ratio: Double) -> String {
        ratio > 0 ? "1:\(Int(ratio.rounded()))" : "—"
    }
}
