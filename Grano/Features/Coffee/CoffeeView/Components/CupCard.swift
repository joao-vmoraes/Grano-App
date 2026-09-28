//
//  CupCard.swift
//  Grano
//
//  Created by Débora Lemos on 17/09/26.
//

import SwiftUI

struct CupCard: View {
    var body: some View {
        
        ZStack (alignment: .leading){
            
            RoundedRectangle(cornerRadius: 20)
                .frame(width: 176, height: 121)
                .foregroundColor(Color.accent)
            
            VStack (alignment: .leading, spacing: 10){
                HStack (alignment: .center){
                    Image(systemName: "cup.and.saucer.fill")
                        .foregroundStyle(Color.white)
                        .font(.system(size: 29))

                    Text("02")
                        .fontDesign(.serif)
                        .font(.title)
                        .foregroundStyle(Color.white)
                        .padding(.leading, 50)
                }
               
                
                Text("Xícaras\ntomadas hoje")
                    .foregroundStyle(Color.white)
                    .font(.default)
                    .bold()
                
            } .padding(.leading, 20)
            
               //perguntar qual é o espaçamento que estão usando.
            
        }
    }
}

#Preview {
    CupCard()
}
