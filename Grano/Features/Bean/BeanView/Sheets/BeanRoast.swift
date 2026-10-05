//
//  BeanSheet5.swift
//  Grano
//
//  Created by Débora Lemos on 23/09/26.
//

import SwiftUI

struct BeanRoast: View {
    @Binding var page: Int
    @Binding var selectedRoast: Roast?
    @Binding var selectedGrind: Grind?

    var body: some View {
        VStack {
            Image("roastImage")
                .resizable()
                .scaledToFit()
                .frame(width: 72, height: 72)
                .padding(.bottom, 25)

            Form {
                Section {
                    RoastCases(selectedRoast: $selectedRoast)

                } header: {
                    Text("Escolha as notas do grão")
                        .font(.title)
                        .fontDesign(.serif)
                        .fontWeight(.regular)
                        .foregroundStyle(.black)
                        .padding(.bottom, 20)

                }
                .listRowBackground(Color.white)

                Section("Seu Café é em Grão ou é Moido?") {

                    GrindCases(selectedGrind: $selectedGrind)

                }
                .listRowBackground(Color.white)
            }
            .presentationDetents([.fraction(0.9)])
            .presentationBackgroundInteraction(.automatic)
            NextButton(isDisable: false, action: { page += 1 })
                .disabled(selectedRoast == nil || selectedGrind == nil)

        }
        .padding(.top, 100)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground).ignoresSafeArea())
    }
}

#Preview {
    BeanRoast(
        page: .constant(4),
        selectedRoast: .constant(Roast(rawValue: "")),
        selectedGrind: .constant(Grind(rawValue: ""))
    )
}
