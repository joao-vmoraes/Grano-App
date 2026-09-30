//
//  ProportionElements.swift
//  Grano
//
//  Created by Débora Lemos on 17/09/26.
//

import SwiftUI

struct ProportionElements: View {
    let brew: Brew
    
    var body: some View {
        VStack {
            HStack{
                ZStack{
                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                        .foregroundStyle(Color("Bean"))
                        .aspectRatio(1.618, contentMode: .fit)
                        
                    HStack {
                        Image("coffeeBean")
                            .resizable()
                            .frame (width: 30, height: 30)
                        Text("\(brew.coffee) g")
                            .font(.system(size: 30, design: .serif))
                            .padding (10)
                            .foregroundStyle(.white)
                            .bold()
                    }
                    
                }
                
                ZStack{
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .foregroundStyle(Color("Water"))
                        .aspectRatio(1.618, contentMode: .fit)
                    
                    HStack {
                        Image(systemName: "drop.fill")
                            .resizable()
                            .foregroundStyle(.white)
                            .scaledToFit()
                        
                            .frame (width: 30, height: 30)
                        Text("\(brew.water) ml")
                            .font(.system(size: 30, design: .serif))
                            .foregroundStyle(.white)
                            .padding(10)
                            .bold()
                    }
                    
                }
                
            }
            .padding(10)
            ZStack{
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .foregroundStyle(.accent)
                    .frame(height: 140)
                HStack {
                    VStack {
                        Image("proportion")
                            .resizable()
                            .frame (width: 40, height: 40)
                            .padding(.trailing, 30)
                            .padding(8)
                        Text("Proporção utilizada")
                            .font(.system(size: 18, design: .serif))
                            .foregroundStyle(.white)
                            .padding(.trailing, 30)
                            .bold()
                    }
//                    .padding(.trailing, 40)
                    Text(String(format: "%.2f", brew.proportion))
                        .font(.system(size: 45, design: .serif))
                        .foregroundStyle(.white)
                        .padding(10)
                        .bold()
                    
                }
            }
            .padding(.trailing, 10)
            .padding(.leading, 10)
        }
        
        
    }
    
}

#Preview {
    ProportionElements(
        brew: Brew (
            name: "V60",
            coffee: 30,
            water: 200,
            proportion: 1.10,
            steps: Step.V60
        )
    )
}
