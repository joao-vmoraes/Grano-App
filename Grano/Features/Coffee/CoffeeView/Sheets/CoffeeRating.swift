//
//  CoffeeSheet3.swift
//  Grano
//
//  Created by João Vitor Moraes de Andrade on 22/09/26.
//

import SwiftUI

struct CoffeeRating: View {
    @Binding var cups: Int
    @Binding var stars: Double
    @Binding var description: String
    @Binding var page: Int

    var body: some View {
        VStack {
            Image("coffeeConversation")
                .resizable()
                .scaledToFit()
                .frame(width: 72, height: 72)
                .padding(.bottom, 25)

            Form {
                Section {

                } header: {
                    Text("Avalie o Seu Café!")
                        .font(.title)
                        .fontDesign(.serif)
                        .fontWeight(.regular)
                        .foregroundStyle(.black)
                        .padding(.bottom, 20)
                }
                .listRowBackground(Color.white)

                Section("Quantas Xícaras Rendeu?") {
                    HStack {
                        Image("coffeecup2")
                            .resizable()
                            .frame(maxWidth: 40, maxHeight: 27)
                        Spacer()
                        Text("\(cups)")
                        Spacer()
                        Stepper(
                            "",
                            value: $cups,
                            in: 1...5
                        )
                    }
                }
                .listRowBackground(Color.white)


                Section("Quantas Estrelas Você Daria?") {
                    HStack {
                        Rating(rating: stars)

                        Spacer()

                        Stepper(
                            "",
                            value: $stars,
                            in: 0...5
                        )

                    }
                }
                .listRowBackground(Color.white)

                Section("O Que Você Achou Desse Café?") {
                    TextField(
                        "Nenhuma Descrição do Barista",
                        text: $description,
                        axis: .vertical
                    )
                    .lineLimit(3...8)
                }
                .listRowBackground(Color.white)

            }
            .presentationDetents([.fraction(0.9)])

            NextButton(isDisable: false, action: { page += 1 })

        }
        .padding(.top, 100)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground).ignoresSafeArea())

    }
}

#Preview {
    CoffeeRating(
        cups: .constant(1),
        stars: .constant(4),
        description: .constant(""),
        page: .constant(5)
    )
}
