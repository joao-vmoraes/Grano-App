//
//  BrewTagsList.swift
//  Grano
//
//  Created by Débora Lemos on 22/09/26.
//

import SwiftUI

struct BrewTagsList: View {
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
        HStack (spacing: 15) {
            
            HStack {
                Image(systemName: "clock")
                
                Text(formattedTime)
                    .font(.caption)
                    .lineLimit(1)
                    .fixedSize(horizontal: true, vertical: false)
            }
            .padding(.horizontal, 9)
            .padding(.vertical, 4)
            .overlay(
                Capsule()
                    .stroke(Color("AccentColor"), lineWidth: 1)
            )
            
            HStack {
                Image(systemName: "chart.pie")
                
                Text(String(format: "%.2f", brew.proportion))
                    .font(.caption)
                    .lineLimit(2)
                    .fixedSize(horizontal: true, vertical: false)
            }
            .padding(.horizontal, 9)
            .padding(.vertical, 4)
            .overlay(
                Capsule()
                    .stroke(Color("AccentColor"), lineWidth: 1)
            )
            
            HStack {
                Image(systemName: "list.number")
                
                Text("\(brew.amount_steps) etapas")
                    .font(.caption)
                    .lineLimit(1)
                    .fixedSize(horizontal: true, vertical: false)
            }
            .padding(.horizontal, 9)
            .padding(.vertical, 4)
            .overlay(
                Capsule()
                    .stroke(Color("AccentColor"), lineWidth: 1)
            )
        }
    }
}

#Preview {
    BrewTagsList(
        brew: Brew.V60Brew
    )
}
