//
//  BrewDefaultModel.swift
//  Grano
//
//  Created by Maria Clara Souza  on 17/09/26.
//

import Foundation

extension Brew {
    
    static let brews = [V60Brew, PrensaFrancesaBrew, ChemexBrew]

    static let V60Brew : Brew =
        Brew(
            recomended : true,
            name : "V60",
            coffee : 20,
            water : 300,
            proportion : 1.15,
            steps : Step.V60
        )
    
    static let ChemexBrew : Brew =
        Brew(
            recomended : true,
            name : "Chemex",
            coffee : 30,
            water : 480,
            proportion : 1.16,
            steps : Step.Chemex
        )
    
    static let PrensaFrancesaBrew : Brew =
        Brew(
            recomended : true,
            name : "Prensa Francesa",
            coffee : 30,
            water : 450,
            proportion : 1.15,
            steps : Step.PrensaFrancesa
        )

}

//var recomended : Bool
//var name: String
//var coffee : Int
//var water: Int
//var proportion: Double
//var amount_steps: Int
//var steps : [Step]
