//
//  CoffeModel.swift
//  Grano
//
//  Created by Luísa Simões on 15/09/26.
//

import Foundation
import SwiftData

enum CoffeeDateGroup {
    case today
    case thisWeek
    case lastMonth
    case older
}

enum FlavorIssue: String {
    case tooBitter = "Muito amargo"
    case tooAcidic = "Muito ácido"
    case tooWeak = "Muito fraco"
    case watery = "Aguado"
    case notSweetEnough = "Pouco doce"
    
    var suggestion: String {
        switch self {
        case .tooBitter:
            return "Tente reduzir o tempo de extração ou usar uma moagem mais grossa."
        case .tooAcidic:
            return "Tente aumentar o tempo de extração ou usar uma moagem mais fina."
        case .tooWeak:
            return "Aumente a quantidade de café ou reduza a quantidade de água."
        case .watery:
            return "Use mais café ou reduza a quantidade de água."
        case .notSweetEnough:
            return "Experimente aumentar ligeiramente o tempo de extração."
        }
    }
}

@Model
class Coffee {
    var name: String
    var info: String?
    var cup: Int?
    var photo: String? = "cupDefault"
    @Attribute(.externalStorage) var photoData: Data?
    var stars: Double
    var bean: Bean
    var brew: Brew?
    var ingredients: [String] = []

    var dateCreated: Date

    
    init(name: String,
         info: String? = "",
         cup: Int? = nil,
         photo: String?,
         ingredients: [String] = [],
         photoData: Data? = nil,
         stars: Double,
         bean: Bean,
         brew: Brew? = nil,
         dateCreated: Date = Date()) {
        self.name = name
        self.info = info
        self.cup = cup
        self.photo = photo
        self.ingredients = ingredients
        self.photoData = photoData
        self.stars = stars
        self.bean = bean
        self.brew = brew
        self.dateCreated = dateCreated
    }
}
