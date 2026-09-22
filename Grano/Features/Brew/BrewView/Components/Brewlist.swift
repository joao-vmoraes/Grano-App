//
//  Brewlist.swift
//  Grano
//
//  Created by Débora Lemos on 17/09/26.
//

import SwiftUI

struct Brewlist: View {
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
                        Text("\(Image(systemName: "clock")) 5 min")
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
                        Text("\(Image(systemName: "chart.pie")) 1 : 15.0")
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
                        Text("\(Image(systemName: "list.number")) 5 passos")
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
    Brewlist()
}
