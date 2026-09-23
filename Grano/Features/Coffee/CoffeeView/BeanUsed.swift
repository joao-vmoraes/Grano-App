//
//  BeanUsed.swift
//  Grano
//
//  Created by Maria Clara Souza  on 23/09/26.
//

import SwiftUI

struct BeanUsed: View {
    var body: some View {
        ZStack (alignment: .center){
            
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color("AccentColor"), lineWidth: 1)
                .frame(width: 355, height: 121)
                
            HStack (spacing: 90){
                Image("beanDefault")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 70)
                    .padding(.leading, 23)
                    
                
                VStack (alignment: .leading, spacing: 10){
                   
                        Text("Marca")
                            .foregroundStyle(Color.secondary)
                            .padding(.leading, 23)
                            
                        Text("Bolo de Chocolate")
                            .fontDesign(.serif)
                            .font(.title2)
                            .multilineTextAlignment(.leading)
                            .frame(maxWidth: 150)
                    
                }
               
                
                
            }
            
        }
    }
}

#Preview {
    BeanUsed()
}
