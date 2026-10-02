//
//  CupCard.swift
//  Grano
//
//  Created by Débora Lemos on 17/09/26.
//

import SwiftUI
import SwiftData

struct CupCard: View {
    @Query private var coffees: [Coffee]
    private var todayCoffees: [Coffee] {
        coffees.filter {
            Calendar.current.isDateInToday($0.dateCreated)
        }
    }
    var body: some View {
        
        ZStack (alignment: .leading){
            
            RoundedRectangle(cornerRadius: 20)                 .foregroundStyle(Color.accent)
            
            VStack (alignment: .leading, spacing: 10){
                
                HStack {
                    Image(systemName: "cup.and.saucer.fill")
                        .foregroundStyle(Color.white)
                        .font(.system(size: 24))

                    Spacer()
                    
                    Text("\(todayCoffees.count)")
                        .foregroundStyle(Color.white)
                        .fontDesign(.serif)
                        .font(.title)
                }
                
                Text("Xícaras\ntomadas hoje")
                    .foregroundStyle(Color.white)
                    .font(.default)
                    .bold()
                
            } .padding(15)
        }
    }
}

#Preview {
    CupCard()
}
