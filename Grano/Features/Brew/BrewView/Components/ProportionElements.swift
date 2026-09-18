//
//  ProportionElements.swift
//  Grano
//
//  Created by Débora Lemos on 17/09/26.
//

import SwiftUI

struct ProportionElements: View {
    var body: some View {
        HStack{
            ZStack{
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .foregroundStyle(.tint)
                    .aspectRatio(1.618, contentMode: .fit)
                    .padding(10)
                HStack {
                    Image("coffeeBean")
                        .resizable()
                        .frame (width: 30, height: 30)
                    Text ("Coffee")
                }
            }
            ZStack{
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .foregroundStyle(.tint)
                    .aspectRatio(1.618, contentMode: .fit)
                    .padding(10)
                HStack {
                    Image(systemName: "drop.fill")
                        .resizable()
                        .scaledToFit()
                        .frame (width: 30, height: 30)
                    Text("Water")
                }
                    
                
            }
        }
        
    }
    
}
//637991
//7F5B3B
//4B2F24
#Preview {
    ProportionElements()
}
