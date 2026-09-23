//
//  GramsUsed.swift
//  Grano
//
//  Created by Maria Clara Souza  on 22/09/26.
//

import SwiftUI

struct GramsUsed: View {
    var body: some View {
        ZStack (alignment: .center){
            
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color("AccentColor"), lineWidth: 1)
                .frame(width: 176, height: 121)
                
            
            VStack (alignment: .leading, spacing: 10){
                HStack (alignment: .center, spacing: 40){
                    Image("beanDefault")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 32)
                   

                    Text("19g")
                        .fontDesign(.serif)
                        .font(.title)
                        .padding(.leading)
                }
               
                
                Text("Café \nem g")
                    .font(.default)
                    .bold()
                
            }
            
            
        }
    }
}

#Preview {
    GramsUsed()
}
