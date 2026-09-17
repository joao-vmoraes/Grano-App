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
    static let Chemex : [(name : String, timer : Int, info : String?)] = [
        (
            name : "Preparar o filtro",
            timer : 30,
            info : "Coloque o filtro de papel na Chemex, deixando a parte mais espessa voltada para o bico. Enxágue o filtro com água quente para remover possíveis sabores de papel e aquecer o recipiente. Descarte a água utilizada."
        ),
        (
            name : "Adicionar café",
            timer : 10,
            info : "Adicione 20 g de café moído. Nivele suavemente o café para formar uma camada uniforme."
        ),
        (
            name : "Pré-infusão",
            timer : 30,
            info : "Adicione aproximadamente 60 g de água, garantindo que todo o café fique molhado. Faça uma leve agitação ou movimento circular."
        ),
        (
            name : "Primeira vertida",
            timer : 30,
            info : "Continue despejando a água lentamente, em movimentos circulares, até atingir aproximadamente 200 g. Evite despejar diretamente sobre as paredes do filtro."
        ),
        (
            name : "Segunda vertida",
            timer : 30,
            info : "Continue adicionando água de forma controlada até atingir aproximadamente 320 g. Mantenha o nível da água relativamente constante."
        ),
        (
            name : "Drenagem",
            timer : 90,
            info : "Aguarde a água atravessar completamente o leito de café. Retire o filtro quando a maior parte da água tiver drenado."
        ),
    ]
    static let PrensaFrancesa: [(name: String, timer: Int, info: String?)] = [
        (
            name: "Preparação da prensa",
            timer: 30,
            info: "Aqueça a prensa francesa com água quente. Movimente a água para aquecer o recipiente e descarte-a."
        ),
        (
            name: "Adição do café",
            timer: 10,
            info: "Adicione 20 g de café moído. Para a prensa francesa, utilize uma moagem mais grossa do que a utilizada em métodos de filtragem."
        ),
        (
            name: "Primeira adição de água",
            timer: 15,
            info: "Adicione aproximadamente 320 g de água quente de maneira uniforme, garantindo que todo o café fique submerso."
        ),
        (
            name: "Agitação",
            timer: 10,
            info: "Misture suavemente o café e a água para garantir uma extração uniforme. Coloque a tampa da prensa, sem pressionar o êmbolo."
        ),
        (
            name: "Infusão",
            timer: 240,
            info: "Deixe o café em infusão por aproximadamente 4 minutos. Evite mexer durante esse período."
        ),
        (
            name: "Quebra da crosta",
            timer: 15,
            info: "Após a infusão, retire ou levante a tampa e mexa suavemente a camada formada na superfície. Se houver espuma ou resíduos na superfície, você pode removê-los."
        ),
        (
            name: "Prensagem",
            timer: 20,
            info: "Pressione o êmbolo lentamente e de maneira constante até o final. Evite pressionar com muita força."
        ),
        (
            name: "Servir",
            timer: 10,
            info: "Sirva o café imediatamente após a prensagem para interromper a extração."
        )
    ]
}
