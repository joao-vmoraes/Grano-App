//
//  BeanModel.swift
//  Grano
//
//  Created by Luísa Simões on 15/09/26.
//

import SwiftData
import SwiftUI

enum Roast: String, CaseIterable {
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
    
}

@Model
class Bean: Hashable, Identifiable {
    var name: String
    var brand: String
    var info: String?
    
    @Attribute(.externalStorage)
    var photo: Data?
    
    var initialGram: Int
    var currentGram: Int
    
    var stars: Double?
    
    var roast: String
    var grind: String
    var notes: [String]
    
    init(
        name: String,
        brand: String,
        info: String?,
        
        photo: Data? = nil,
        
        initialGram: Int,
        currentGram: Int,
        
        stars: Double? = nil,
        
        roast: String,
        grind: String,
        notes: [String]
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

