//
//  WaterUsed.swift
//  Grano
//
//  Created by Maria Clara Souza  on 22/09/26.
//

import SwiftUI

struct WaterUsed: View {
    var body: some View {
        ZStack (alignment: .center){
            
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color("AccentColor"), lineWidth: 1)
                .frame(width: 176, height: 121)
                
            
            VStack (alignment: .leading, spacing: 10){
                HStack (alignment: .center){
                    Image(systemName: "drop.fill")
                        .foregroundStyle(Color.black)
                        .font(.system(size: 29))

                    Text("200ml")
                        .fontDesign(.serif)
                        .font(.title)
                        .padding(.leading)
                }
               
                
                Text("água \nem ml")
                    .font(.default)
                    .bold()
                
            }
            
        }
    }
}

#Preview {
    WaterUsed()
}
