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
            steps: Step.V60,
            details: """
            O V60 é um método de filtragem manual que utiliza um filtro de papel em formato cônico. A forma de despejar a água permite controlar a extração durante o preparo.

            O método costuma resultar em uma bebida mais limpa e com maior definição das características do café. Moagem, ritmo de despejo e outras variáveis podem ser ajustados de acordo com o resultado desejado.

            Para quem é: para quem gosta de preparo manual, experimentação e de explorar as características do café.
            """,
            image: "v60"
        )

    static let ChemexBrew: Brew =
        Brew(
            recomended: true,
            name: "Chemex",
            coffee: 30,
            water: 480,
            proportion: 1.16,
            steps: Step.Chemex,
            details: """
            A Chemex é um método de filtragem manual que utiliza um filtro de papel mais espesso. O filtro retém partículas e óleos, contribuindo para uma bebida limpa e com poucos sedimentos.

            Seu formato permite preparar diferentes quantidades e favorece uma xícara em que as características do café aparecem com clareza. O resultado pode variar conforme o café e a forma de preparo.

            Para quem é: para quem aprecia bebidas limpas, gosta de métodos manuais e quer preparar mais de uma xícara.
            """,
            image: "chemex"
        )

    static let PrensaFrancesaBrew: Brew =
        Brew(
            recomended: true,
            name: "Prensa Francesa",
            coffee: 30,
            water: 450,
            proportion: 1.15,
            steps: Step.PrensaFrancesa,
            details: """
            A Prensa Francesa é um método de imersão, em que o café permanece em contato com a água durante o preparo. Ao final, um êmbolo com filtro metálico separa o café da bebida.

            O filtro metálico permite a passagem de mais óleos e pequenas partículas, contribuindo para uma bebida com mais corpo e textura. É um método simples, com poucas etapas de preparo.

            Para quem é: para quem prefere uma bebida mais encorpada e procura um preparo simples.
            """,
            image: "frenchPress"
        )

    static let AeropressBrew: Brew =
        Brew(
            recomended: true,
            name: "AeroPress",
            coffee: 15,
            water: 200,
            proportion: 1.13,
            steps: Step.Aeropress,
            details: """
            A AeroPress combina imersão, filtragem e pressão. O café entra em contato com a água e, depois, o êmbolo conduz a bebida por um filtro de papel.

            O método permite variar moagem, tempo, temperatura, quantidade de água e pressão, produzindo resultados diferentes conforme o preparo. Não existe uma única receita que defina a AeroPress.

            Para quem é: para quem gosta de experimentar variáveis e adaptar o preparo ao café e ao resultado desejado.
            """,
            image: "aeropress"
        )

    static let KalitaWaveBrew: Brew =
        Brew(
            recomended: true,
            name: "Kalita Wave",
            coffee: 20,
            water: 300,
            proportion: 1.15,
            steps: Step.KalitaWave,
            details: """
            A Kalita Wave é um método de filtragem manual com dripper de fundo plano, três orifícios e filtro ondulado. Seu formato favorece uma distribuição mais uniforme da água durante o preparo.

            Essa estrutura pode tornar a extração mais previsível e facilitar a repetição do preparo. Ainda assim, o resultado pode variar conforme o café, a moagem e a forma de despejo.

            Para quem é: para quem gosta de café filtrado e procura um método mais estável e fácil de repetir.
            """,
            image: "kalitaWave"
        )

    static let CleverDripperBrew: Brew =
        Brew(
            recomended: true,
            name: "Clever Dripper",
            coffee: 20,
            water: 300,
            proportion: 1.15,
            steps: Step.CleverDripper,
            details: """
            O Clever Dripper combina imersão e filtragem por papel. O café permanece em contato com a água e uma válvula libera a bebida pelo filtro quando o dripper é colocado sobre o recipiente.

            Esse sistema permite controlar o tempo de contato antes da filtragem, resultando em um preparo simples e fácil de repetir. O filtro de papel também contribui para uma bebida com poucos sedimentos.

            Para quem é: para quem gosta da simplicidade da imersão, mas prefere uma bebida filtrada e um preparo fácil de repetir.
            """,
            image: "cleverDripper"
        )
}
