//
//  Brewlist.swift
//  Grano
//
//  Created by Débora Lemos on 17/09/26.
//

import SwiftUI

struct Brewlist: View {
  
var brew: Brew

var totalTime: Int {
    brew.steps.reduce(0) { total, step in
        total + step.timer
    }
}

var formattedTime: String {
    let minutes = totalTime / 60
    let seconds = totalTime % 60
    
    if seconds == 0 {
        return "\(minutes) min"
    } else {
        return "\(minutes) min"
    }
}
    var body: some View {
        HStack{
            VStack{
                Text("Método de Voinha")
                    .frame(width: 240, alignment: .leading)
                    .font(.title2)
                    .fontWeight(.bold)
                    .fontDesign(.serif)
                
                HStack{
                    HStack {
                        Text(formattedTime)
                            .font(.caption)
                            .lineLimit(1)
                            .fixedSize(horizontal: true, vertical: false)
                                .padding(.horizontal, 9)
                                .padding(.vertical, 4)
                                .overlay(
                                    Capsule()
                                        .stroke(Color("AccentColor"), lineWidth: 1)
                                )
                        }
                    HStack {
                        Text("1:\(Int(brew.proportion))")
                            .font(.caption)
                            .lineLimit(1)
                            .fixedSize(horizontal: true, vertical: false)
                                .padding(.horizontal, 9)
                                .padding(.vertical, 4)
                                .overlay(
                                    Capsule()
                                        .stroke(Color("AccentColor"), lineWidth: 1)
                                )
                        }
                    HStack {
                        Text("\(brew.amount_steps) etapas")
                            .font(.caption)
                            .lineLimit(1)
                            .fixedSize(horizontal: true, vertical: false)
                                .padding(.horizontal, 9)
                                .padding(.vertical, 4)
                                .overlay(
                                    Capsule()
                                        .stroke(Color("AccentColor"), lineWidth: 1)
                                )
                        }
                }
            }
            .padding(30)
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .padding(30)
        }
        .background(.quaternary)
        .cornerRadius(20)
        
    }
}

#Preview {
    Brewlist(
        brew: Brew.V60Brew[0])
}
