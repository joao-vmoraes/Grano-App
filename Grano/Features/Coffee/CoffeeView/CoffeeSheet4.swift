//
//  CoffeeSheet3.swift
//  Grano
//
//  Created by João vitor moraes de andrade on 22/09/26.
//

import SwiftUI

struct CoffeeSheet4: View {
    @State var selectedBrew: Brew? = nil
    @State var cups: Int = 0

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
                            in: 0...5
                        )
                    }
                }
                
                Section("Quantas Estrelas Você Daria?") {
                    
                }
            }
            .presentationDetents([.fraction(0.9)])

        }
        .padding(.top, 100)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground).ignoresSafeArea())

    }
}

#Preview {
    CoffeeSheet4()
}
