//
//  ActiveBean.swift
//  Grano
//
//  Created by Débora Lemos on 17/09/26.
//

import SwiftUI

struct ActiveBean: View {
    @State var bean : Bean
    var body: some View {
        ZStack (alignment: .leading){
            
            Rectangle()
                .frame(width: 176, height: 121)
                .cornerRadius(20)
                .foregroundColor(Color.accent)
            
            VStack{
                VStack (alignment: .trailing){
                    
                    HStack (alignment: .top){
                        
                        Image("packageDefaultWhite")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 64, height: 60)
                            .padding(.leading,4)
                        
                        
                        VStack (alignment: .trailing){
                            ZStack {
                                Capsule()
                                    .frame(width: 76, height: 24)
                                    .foregroundStyle(Color.white)
                                Text("Grão Atual")
                                    .font(.caption)
                                    .bold()
                                    .foregroundStyle(Color.black)
                                
                            }
                            
                            
                            Text("\(bean.currentGram)/\(bean.initialGram)g")
                                .font(.title3)
                                .fontDesign(.serif)
                                .padding(.top, 6)
                                .foregroundStyle(Color.white)
                                
                            
                        } .padding(.leading, 7)
                    }
                }
                
                ProgressView(value: 1)
                    .frame(width: 150)
                    .padding(.leading, 13)
            }
        }
    }
}
#Preview {
    ActiveBean(bean : Bean(name: "Morango chocolatado", brand: "Versado", info: "Muito top",initialGram: 200, currentGram: 130, roast: "Média", grind: "Moído", notes: ["Chocolate", "Rosas"]))
}
