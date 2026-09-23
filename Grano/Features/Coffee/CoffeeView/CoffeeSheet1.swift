//
//  BrewSheet1.swift
//  Grano
//
//  Created by João vitor moraes de andrade on 22/09/26.
//

import SwiftUI

struct CoffeeSheet1: View {
    @Binding var page: Int
    @Binding var name: String
    
    var body: some View {
        VStack {
            Image("coffeecup")
                .resizable()
                .scaledToFit()
                .frame(width: 72, height: 72)
                .padding(.bottom, 25)
            
            
            
            
            Form{
                Section {
                    TextField("Nome do Preparo", text: $name)
                }
                
                header: {
                    Text("O Que Você Preparou")
                        .font(.title)
                        .fontDesign(.serif)
                        .fontWeight(.regular)
                        .foregroundStyle(.black)
                        .padding(.bottom, 20)
                }
                .listRowBackground(Color.white)
            }
            .presentationDetents([.fraction(0.9)])
            
            NextButton(isDisable: false, action: { page += 1 } )
                
            }
        .padding(.top, 100)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground).ignoresSafeArea())

    }
        
}

#Preview {
    CoffeeSheet1(page: .constant(1) ,name: .constant(""))
}
