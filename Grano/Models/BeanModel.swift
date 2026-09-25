//
//  BeanModel.swift
//  Grano
//
//  Created by Luísa Simões on 15/09/26.
//

import Foundation
import SwiftData

enum Roast : String, CaseIterable {
    case clara = "Torra Clara"
    case média = "Torra Média"
    case escura = "Torra Escura"
}

enum Grind: String, CaseIterable {
    case grao = "Em Grão"
    case moido = "Moído"
}

enum Notes: String, CaseIterable {
    case frutadas = "Frutadas"
    case doces = "Doces"
    case florais = "Florais"
    case castanhaSementes = "Castanhas e Sementes"
    case achocolatadas = "Achocolatadas"
    case herbais = "Herbais"
    case especiarias = "Especiarias"
    case citricas = "Cítricas"
    
//    var selected: Bool {
//        switch self {
//        case .frutadas: return false
//        case .doces: return false
//        case .florais:  return false
//        case .castanhaSementes: return false
//        case .achocolatadas: return false
//        case .herbais: return false
//        case .especiarias: return false
//        case .citricas: return false
//        }
//    }
}

@Model
class Bean : Hashable, Identifiable {
    var name : String
    var brand : String
    var info : String?
    var photo : String?
    
    var initialGram : Int
    var currentGram : Int
    
    var stars : Double?
    
    var roast : String
    var grind : String
    var notes : [String]
    
    init(
        name : String,
        brand : String,
        info : String?,
        photo : String? = "packageDefault",
        
        initialGram : Int,
        currentGram : Int,
        
        stars : Double? = nil,
        
        roast : String,
        grind : String,
        notes : [String]
    ){
        self.name = name
        self.brand = brand
        self.info = info
        self.photo = photo
        self.initialGram = initialGram
        self.currentGram = currentGram
        self.stars = stars
        self.roast = roast
        self.grind = grind
        self.notes = notes
    }
}

