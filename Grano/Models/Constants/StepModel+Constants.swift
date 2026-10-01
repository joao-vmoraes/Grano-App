//
//  StepModel+Constants.swift
//  Grano
//
//  Created by Luísa Simões on 17/09/26.
//
    extension Step {
        
        static let V60: [Step] = [
            Step(
                name: "Preparar o filtro",
                timer: 30,
                info: "Coloque o filtro no V60 e enxágue com água quente. Isso ajuda a remover o gosto de papel e aquece o equipamento. Descarte a água.",
            ),
            Step(
                name: "Adicionar café",
                timer: 10,
                info: "Adicione 20 g de café moído e nivele suavemente o café no filtro."
            ),
            Step(
                name: "Pré-infusão",
                timer: 30,
                info: "Adicione cerca de 50 g de água, molhando todo o café. Faça um movimento circular suave para garantir que todo o café fique hidratado."
            ),
            Step(
                name: "Primeira vertida",
                timer: 30,
                info: "Despeje a água lentamente, em movimentos circulares, até atingir aproximadamente 200 g."
            ),
            Step(
                name: "Segunda vertida",
                timer: 30,
                info: "Continue despejando a água de forma controlada até atingir 300 g."
            ),
            Step(
                name: "Drenagem",
                timer: 70,
                info: "Aguarde a água passar completamente pelo café antes de retirar o filtro."
            ),
        ]

        static let Chemex: [Step] = [
            Step(
                name: "Preparar o filtro",
                timer: 30,
                info: "Coloque o filtro na Chemex, deixando a parte mais espessa voltada para o bico. Enxágue com água quente para remover o gosto de papel e aquecer o recipiente. Descarte a água."
            ),
            Step(
                name: "Adicionar café",
                timer: 10,
                info: "Adicione 20 g de café moído e nivele suavemente o café para formar uma camada uniforme."
            ),
            Step(
                name: "Pré-infusão",
                timer: 30,
                info: "Adicione cerca de 60 g de água, molhando todo o café. Faça um movimento circular suave para garantir uma hidratação uniforme."
            ),
            Step(
                name: "Primeira vertida",
                timer: 30,
                info: "Continue despejando a água lentamente, em movimentos circulares, até atingir aproximadamente 200 g. Evite despejar diretamente nas paredes do filtro."
            ),
            Step(
                name: "Segunda vertida",
                timer: 30,
                info: "Continue adicionando água de forma controlada até atingir aproximadamente 320 g. Mantenha o nível da água relativamente constante."
            ),
            Step(
                name: "Drenagem",
                timer: 90,
                info: "Aguarde a água passar completamente pelo café. Retire o filtro quando a maior parte da água tiver drenado."
            ),
        ]

        static let PrensaFrancesa: [Step] = [
            Step(
                name: "Preparação da prensa",
                timer: 30,
                info: "Aqueça a prensa com água quente, movimentando a água para aquecer todo o recipiente. Descarte a água antes de começar o preparo."
            ),
            Step(
                name: "Adição do café",
                timer: 10,
                info: "Adicione 20 g de café moído. Para a prensa francesa, utilize uma moagem mais grossa, adequada ao método."
            ),
            Step(
                name: "Primeira adição de água",
                timer: 15,
                info: "Adicione cerca de 320 g de água quente de maneira uniforme, garantindo que todo o café fique submerso."
            ),
            Step(
                name: "Agitação",
                timer: 10,
                info: "Misture suavemente o café e a água para distribuir o café de maneira uniforme. Coloque a tampa sem pressionar o êmbolo."
            ),
            Step(
                name: "Infusão",
                timer: 240,
                info: "Deixe o café em infusão por aproximadamente 4 minutos. Evite mexer durante esse período."
            ),
            Step(
                name: "Quebra da crosta",
                timer: 15,
                info: "Ao final da infusão, retire ou levante a tampa e mexa suavemente a camada formada na superfície. Se houver espuma ou resíduos, você pode removê-los."
            ),
            Step(
                name: "Prensagem",
                timer: 20,
                info: "Pressione o êmbolo lentamente e de maneira constante até o final. Evite aplicar força excessiva."
            ),
            Step(
                name: "Servir",
                timer: 10,
                info: "Sirva o café imediatamente após a prensagem para interromper a extração."
            )
        ]
        static let Aeropress: [Step] = [
            Step(
                name: "Preparar o filtro",
                timer: 30,
                info: "Coloque o filtro de papel na tampa da AeroPress e enxágue com água quente. Isso ajuda a remover o gosto de papel e aquece o equipamento. Descarte a água."
            ),
            Step(
                name: "Adicionar café",
                timer: 10,
                info: "Adicione 15 g de café moído e nivele suavemente o café na câmara."
            ),
            Step(
                name: "Primeira adição de água",
                timer: 30,
                info: "Adicione cerca de 50 g de água quente, garantindo que todo o café fique molhado. Faça uma leve agitação para uniformizar a extração."
            ),
            Step(
                name: "Infusão",
                timer: 60,
                info: "Aguarde a infusão com a AeroPress aberta. Evite movimentar o equipamento durante esse período."
            ),
            Step(
                name: "Segunda adição de água",
                timer: 20,
                info: "Complete com água quente até atingir aproximadamente 200 g. Mexa suavemente para misturar."
            ),
            Step(
                name: "Prensagem",
                timer: 30,
                info: "Encaixe o filtro e pressione o êmbolo lentamente e de maneira constante. Pare ao ouvir o sinal de ar."
            ),
            Step(
                name: "Servir",
                timer: 10,
                info: "Retire a AeroPress e sirva o café imediatamente."
            )
        ]

        static let KalitaWave: [Step] = [
            Step(
                name: "Preparar o filtro",
                timer: 30,
                info: "Coloque o filtro na Kalita Wave e enxágue com água quente. Isso ajuda a remover o gosto de papel e aquece o equipamento. Descarte a água."
            ),
            Step(
                name: "Adicionar café",
                timer: 10,
                info: "Adicione 20 g de café moído e nivele suavemente o café no filtro."
            ),
            Step(
                name: "Pré-infusão",
                timer: 30,
                info: "Adicione cerca de 60 g de água, molhando todo o café. Faça um movimento circular suave para garantir uma hidratação uniforme."
            ),
            Step(
                name: "Primeira vertida",
                timer: 30,
                info: "Continue despejando a água lentamente, em movimentos circulares, até atingir aproximadamente 200 g."
            ),
            Step(
                name: "Segunda vertida",
                timer: 30,
                info: "Continue adicionando água de forma controlada até atingir aproximadamente 300 g. Evite despejar diretamente nas paredes do filtro."
            ),
            Step(
                name: "Drenagem",
                timer: 60,
                info: "Aguarde a água passar completamente pelo café. Retire o filtro quando a maior parte da água tiver drenado."
            )
        ]

        static let CleverDripper: [Step] = [
            Step(
                name: "Preparar o filtro",
                timer: 30,
                info: "Coloque o filtro de papel no Clever Dripper e enxágue com água quente. Isso ajuda a remover o gosto de papel e aquece o equipamento. Descarte a água."
            ),
            Step(
                name: "Adicionar café",
                timer: 10,
                info: "Adicione 20 g de café moído e nivele suavemente o café no filtro."
            ),
            Step(
                name: "Adicionar água",
                timer: 30,
                info: "Adicione cerca de 300 g de água quente de maneira uniforme, garantindo que todo o café fique submerso."
            ),
            Step(
                name: "Agitação",
                timer: 10,
                info: "Misture suavemente o café e a água para garantir que todo o café fique hidratado."
            ),
            Step(
                name: "Infusão",
                timer: 150,
                info: "Coloque a tampa e deixe o café em infusão por aproximadamente 2 minutos e 30 segundos."
            ),
            Step(
                name: "Drenagem",
                timer: 60,
                info: "Posicione o Clever Dripper sobre a xícara ou recipiente e aguarde o café passar completamente pelo filtro."
            ),
            Step(
                name: "Servir",
                timer: 10,
                info: "Retire o Clever Dripper e sirva o café imediatamente."
            )
        ]
    }
