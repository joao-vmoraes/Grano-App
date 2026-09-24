//
//  BrewSheet1.swift
//  Grano
//
//  Created by João vitor moraes de andrade on 22/09/26.
//

import SwiftUI

struct BrewSheet2: View {
    @State var gram: Int? 
    @State var water: Int?
    
    var body: some View {
        VStack {
            Image("brewproportion")
                .resizable()
                .scaledToFit()
                .frame(width: 72, height: 72)
                .padding(.bottom, 25)
            
            
            
            
            Form{
                Section {
                    TextField("Gramas", value: $gram, format: .number)
                    TextField("Água", value: $water, format: .number)
                }
                
                header: {
                    Text("Quais as Proporções do Preparo")
                        .font(.title)
                        .fontDesign(.serif)
                        .fontWeight(.regular)
                        .foregroundStyle(.black)
                        .padding(.bottom, 20)
                }
                .listRowBackground(Color.white)
            }
            .presentationDetents([.fraction(0.9)])
            
            
                
            }
        .padding(.top, 100)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground).ignoresSafeArea())

    }
        
}

#Preview {
    BrewSheet2()
}
