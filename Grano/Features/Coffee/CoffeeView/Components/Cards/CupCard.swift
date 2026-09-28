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
            
            RoundedRectangle(cornerRadius: 20) //modificador ja interno de borda
                .foregroundStyle(Color.accent)
            
            VStack (alignment: .leading, spacing: 10){
                
                HStack {
                    Image(systemName: "cup.and.saucer.fill")
                        .foregroundStyle(Color.white)
                        .font(.system(size: 20))

                    Spacer()
                    
                    Text("02")
                        .foregroundStyle(Color.white)
                        .fontDesign(.serif)
                        .font(.title)
                }
                
                Text("Xícaras\ntomadas hoje")
                    .foregroundStyle(Color.white)
                    .font(.default)
                    .bold()
                
            } .padding(10)
        }
    }
}

#Preview {
    CupCard()
}
