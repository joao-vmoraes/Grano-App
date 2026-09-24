//
//  BeanUsed.swift
//  Grano
//
//  Created by Maria Clara Souza  on 23/09/26.
//

import SwiftUI

struct BeanUsed: View {
    
    @Bindable var bean: Bean
    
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
                   
                    Text(bean.brand)
                            .foregroundStyle(Color.secondary)
                            .multilineTextAlignment(.leading)
                            .padding(.leading, 20)
                            
                    Text(bean.name)
                            .fontDesign(.serif)
                            .font(.title2)
                            .multilineTextAlignment(.leading)
                            .frame(maxWidth: 130)
                    
                    
                }
               
                
                
            }
            
        }
    }
}

#Preview {
    BeanUsed( bean: Bean(name: "mel e baunilha", brand: "Versado", info: "O grão perfeito para apreciar", initialGram: 300, currentGram: 250, roast: "clara", grind: "grao", notes: ["frutadas"]))
}
