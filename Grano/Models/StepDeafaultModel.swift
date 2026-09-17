//
//  StepDeafaultModel.swift
//  Grano
//
//  Created by Luísa Simões on 17/09/26.
//

import Foundation

extension Step {
    static let V60 : [(name : String, timer : Int, info : String?)] = [
        (
            name : "Preparar o filtro",
            timer : 30,
            info : "Coloque o filtro no V60 e enxágue com água quente. Isso remove gosto de papel e aquece o equipamento. Descarte a água."
        ),
        (
            name : "Adicionar café",
            timer : 10,
            info : "Coloque 20 g de café moído e nivele o leito de café."
        ),
        (
            name : "Pré-infusão",
            timer : 30,
            info : "Adicione aproximadamente 50 g de água, molhando todo o café. Faça uma pequena agitação ou movimento circular."
        ),
        (
            name : "Primeira vertida",
            timer : 30,
            info : "Continue despejando lentamente até atingir cerca de 200 g. Utilize movimentos circulares controlados."
        ),
        (
            name : "Segunda vertida",
            timer : 30,
            info : "Continue adicionando água até atingir 320 g."
        ),
        (
            name : "Drenagem",
            timer : 70,
            info : "Aguarde a água atravessar completamente o leito de café."
        ),

    ]
}
