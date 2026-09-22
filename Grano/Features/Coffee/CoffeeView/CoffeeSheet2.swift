//
//  BrewSheet1.swift
//  Grano
//
//  Created by João vitor moraes de andrade on 22/09/26.
//

import SwiftData
import SwiftUI

struct CoffeeSheet2: View {
    var beans: [Bean] = [
        Bean(
            name: "öla",
            brand: "ss",
            info: "sds",
            initialGram: 2,
            currentGram: 3,
            roast: "sdsd",
            grind: "3232",
            notes: ["23"]
        ),
        Bean(
            name: "öla",
            brand: "ss",
            info: "sds",
            initialGram: 2,
            currentGram: 3,
            roast: "sdsd",
            grind: "3232",
            notes: ["23"]
        ),
    ]
    @State var selectedBean: Bean?
    @State var otherIngredients: Bool = false

    var body: some View {
        VStack {
            Image("packageDefault")
                .resizable()
                .scaledToFit()
                .frame(width: 72, height: 72)
                .padding(.bottom, 25)

            Form {
                Section {

                    BeansListComponent(
                        selectedBean: $selectedBean,
                        beans: beans
                    )

                } header: {
                    Text("Qual o Grão Utilizado")
                        .font(.title)
                        .fontDesign(.serif)
                        .fontWeight(.regular)
                        .foregroundStyle(.black)
                        .padding(.bottom, 20)
                }

                HStack {
                    Text("Outros Ingredientes")
                    Spacer()
                    Toggle("", isOn: $otherIngredients)
                        .toggleStyle(.switch)
                }
            }

            .listRowBackground(Color.white)
        }

        .presentationDetents([.fraction(0.9)])
        .padding(.top, 100)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground).ignoresSafeArea())
    }

}

#Preview {
    CoffeeSheet2()
}
