//
//  BeanSheet5.swift
//  Grano
//
//  Created by João vitor moraes de andrade on 24/09/26.
//

import SwiftUI

struct BeanSheet5: View {
    var body: some View {
        VStack {
            Image("proportionimage")
                .resizable()
                .scaledToFit()
                .frame(width: 72, height: 72)
                .padding(.bottom, 25)

            Form {
                Section {
//                    RoastCases(selectedRoast: $selectedRoast)
                    
                }
                header: {
                    Text("Quantas Gramas Tem o Pacote?")
                        .font(.title)
                        .fontDesign(.serif)
                        .fontWeight(.regular)
                        .foregroundStyle(.black)
                        .padding(.bottom, 20)
                }
                .listRowBackground(Color.white)
            }
            .presentationDetents([.fraction(0.9)])
            .presentationBackgroundInteraction(.automatic)
//            NextButton(isDisable: false, action: { page += 1 })
//                .disabled(selectedRoast == nil)

        }
        .padding(.top, 100)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground).ignoresSafeArea())
    }
}

#Preview {
    BeanSheet5()
}
