//
//  BrewMethod.swift
//  Grano
//
//  Created by Maria Clara Souza  on 22/09/26.
//

import SwiftUI

struct BrewMethod: View {
    
    @Bindable var brew: Brew
    
    var body: some View {
        ZStack (alignment: .center){
            
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color("AccentColor"), lineWidth: 1)
                .frame(width: 355, height: 121)
            
            
            
            HStack (alignment: .center, spacing: 50){
                    
                Text(brew.name)
                        .fontDesign(.serif)
                        .font(.title)
                       
                
                Image(systemName: "drop.fill")
                    .foregroundStyle(Color.black)
                    .font(.system(size: 29))
                
                    Text("Preparo\n Grano")
                        .font(.default)
                        .bold()
                }
            
        }
    }
}

#Preview {
    BrewMethod(
        brew: Brew(
            recomended: true,
            name: "Chemex",
            coffee: 20,
            water: 200,
            proportion: 1.15,
            steps: []
        )
    )
}
