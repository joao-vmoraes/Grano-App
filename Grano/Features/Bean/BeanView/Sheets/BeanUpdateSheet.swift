//
//  BeanUpdate.swift
//  Grano
//
//  Created by João vitor moraes de andrade on 03/10/26.
//

import SwiftUI
import SwiftData

struct BeanUpdateSheet: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    
    @State var gram: Int? = nil
    @Bindable var bean: Bean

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
                .listRowBackground(Color.white)


            }
            NextButton(isDisable: false, action: {
                
                do {
                    bean.currentGram = gram!
                    try modelContext.save()
                    dismiss()
                } catch {
                    print("ERROR; \(error)")
                }
            })
                .disabled(gram == nil || gram! <= 0 || gram! > bean.initialGram)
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
            BeanUpdateSheet(
                bean: Bean(
                    name: "",
                    brand: "",
                    info: "",
                    initialGram: 0,
                    currentGram: 0,
                    roast: "",
                    grind: "",
                    notes: [""]
                )
            )
        }
}
