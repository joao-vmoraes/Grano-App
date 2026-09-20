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
            
            Rectangle()
                .frame(width: 176, height: 121)
                .cornerRadius(20)
                .foregroundColor(Color.gray)
            
            VStack (alignment: .leading){
                HStack (alignment: .center){
                    Image(systemName: "cup.and.saucer.fill")
                        .foregroundStyle(Color.black)
                        .font(.system(size: 29))

                    Text("02")
                        .fontDesign(.serif)
                        .font(.title)
                        .padding(.leading, 50)
                }
                
                Text("02")
                    .font(.default)
                    .bold()
                    .padding(.top, 6)
                    .padding(.leading, 4)
                
            } .padding(.leading, 20) //perguntar qual é o espaçamento que estão usando.
            
        }
    }
}

#Preview {
    CupCard()
}
