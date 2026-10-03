//
//  BeanUpdate.swift
//  Grano
//
//  Created by João vitor moraes de andrade on 03/10/26.
//

import SwiftUI

struct BeanUpdateSheet: View {
    @Environment(\.dismiss) private var dismiss
    @State var gram: Int? = nil

    var body: some View {

        VStack {
            Image("BeanSheetIcon")
                .resizable()
                .scaledToFit()
                .frame(width: 72, height: 72)
                .padding(.bottom, 25)

            Form {
                Section {

                    HStack {
                        TextField(
                            "\(gram ?? 100)g",
                            value: $gram,
                            format: .number
                        )
                    }

                } header: {
                    Text("Adicione a Quantidade Atual")
                }

            }
            NextButton(isDisable: false, action: { dismiss() })
                .disabled(gram == nil || gram! <= 0)
                .presentationDetents([.fraction(0.6)])
                .presentationBackgroundInteraction(.automatic)
        }
        .padding(.top, 100)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground).ignoresSafeArea())
    }
}

#Preview {
    Color(.systemGroupedBackground)
        .ignoresSafeArea()
        .sheet(isPresented: .constant(true)) {
            BeanUpdateSheet()
        }
}
