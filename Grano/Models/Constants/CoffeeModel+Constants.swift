//
//  CoffeeModel+Constants.swift
//  Grano
//
//  Created by Juliano on 28/09/26.
//


extension Coffee {
    static var coffees: [Coffee] = [
        Coffee (
            name: "Espresso",
            info: "skbcdwjf",
            cup: 2,
            photo: "coffeeBean",
            stars: 2.5,
            bean: Bean(
                name: "Bolo de Chocolate",
                brand: "Versado",
                info: "coffeeBean",
                initialGram: 200,
                currentGram: 200,
                roast: "Média",
                grind: "Em Grão",
                notes: ["Achocolatado"])
        ),
        Coffee(
            name: "Espresso2",
            info: "skbcdwjf",
            cup: 2,
            photo: "coffeeBean",
            stars: 2.5,
            bean: Bean(
                name: "Bolo de Chocolate",
                brand: "Versado",
                info: "coffeeBean",
                initialGram: 200,
                currentGram: 200,
                roast: "Média",
                grind: "Em Grão",
                notes: ["Achocolatado"])
        ),
        Coffee(
            name: "Espresso3",
            info: "skbcdwjf",
            cup: 2,
            photo: "coffeeBean",
            stars: 2.5,
            bean: Bean(
                name: "Bolo de Chocolate",
                brand: "Versado",
                info: "coffeeBean",
                initialGram: 200,
                currentGram: 200,
                roast: "Média",
                grind: "Em Grão",
                notes: ["Achocolatado"])
        ),
    ]
}
