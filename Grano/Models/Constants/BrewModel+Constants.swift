//
//  BrewModel+Constants.swift
//  Grano
//
//  Created by Maria Clara Souza on 17/09/26.
//

extension Brew {
    static let brews = [
        V60Brew,
        PrensaFrancesaBrew,
        ChemexBrew,
        AeropressBrew,
        KalitaWaveBrew,
        CleverDripperBrew
    ]

    static let V60Brew: Brew =
        Brew(
            recomended: true,
            name: "V60",
            coffee: 20,
            water: 300,
            proportion: 1.15,
            steps: Step.V60
        )

    static let ChemexBrew: Brew =
        Brew(
            recomended: true,
            name: "Chemex",
            coffee: 30,
            water: 480,
            proportion: 1.16,
            steps: Step.Chemex
        )

    static let PrensaFrancesaBrew: Brew =
        Brew(
            recomended: true,
            name: "Prensa Francesa",
            coffee: 30,
            water: 450,
            proportion: 1.15,
            steps: Step.PrensaFrancesa
        )

    static let AeropressBrew: Brew =
        Brew(
            recomended: true,
            name: "AeroPress",
            coffee: 15,
            water: 200,
            proportion: 1.13,
            steps: Step.Aeropress
        )

    static let KalitaWaveBrew: Brew =
        Brew(
            recomended: true,
            name: "Kalita Wave",
            coffee: 20,
            water: 300,
            proportion: 1.15,
            steps: Step.KalitaWave
        )

    static let CleverDripperBrew: Brew =
        Brew(
            recomended: true,
            name: "Clever Dripper",
            coffee: 20,
            water: 300,
            proportion: 1.15,
            steps: Step.CleverDripper
        )
}
