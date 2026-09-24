//
//  BrewTagsOverview.swift
//  Grano
//
//  Created by Débora Lemos on 22/09/26.
//

import SwiftUI

struct BrewTagsOverview: View {
    var brew: Brew
    
    var totalTime: Int {
        brew.steps.reduce(0) { total, step in
            total + step.timer
        }
    }
    
    var formattedTime: String {
        let minutes = totalTime / 60
        return "\(minutes) min"
    }
    
    var body: some View {
        HStack (spacing: 15) {
            
            HStack {
                Image(systemName: "clock")
                    .font(.body)
                
                Text(formattedTime)
                    .font(.body)
                    .lineLimit(1)
                    .fixedSize(horizontal: true, vertical: false)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 4)
            .overlay(
                Capsule()
                    .stroke(Color("AccentColor"), lineWidth: 1)
            )
            
            HStack {
                Image(systemName: "chart.pie")
                    .font(.body)
                
                Text("1:\(Int(brew.proportion))")
                    .font(.body)
                    .lineLimit(1)
                    .fixedSize(horizontal: true, vertical: false)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 4)
            .overlay(
                Capsule()
                    .stroke(Color("AccentColor"), lineWidth: 1)
            )
            
            HStack {
                Image(systemName: "list.number")
                    .font(.body)
                
                Text("\(brew.amount_steps) etapas")
                    .font(.body)
                    .lineLimit(1)
                    .fixedSize(horizontal: true, vertical: false)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 4)
            .overlay(
                Capsule()
                    .stroke(Color("AccentColor"), lineWidth: 1)
            )
        }
    }
}

#Preview {
    BrewTagsOverview(
        brew: Brew.V60Brew[0]
    )
}
