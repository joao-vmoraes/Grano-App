//
//  MainBean.swift
//  Grano
//
//  Created by Débora Lemos on 17/09/26.
//

import SwiftUI

struct MainBean: View {
    @State var bean : Bean
    
    var body: some View {
            Button {
                
            } label: {
                
                ZStack() {
                    
                    Rectangle()
                        .foregroundStyle(.white) // verificar a cor depois
                        .frame(width: 360, height: 176)
                        .cornerRadius(20)
                        .overlay(
                            HStack{
                                Image("\(bean.photo ?? "packageExample")")
                                    .resizable()
                                    .frame(width: 130, height: 135)
                                    .cornerRadius(20)
//                                    .padding(20)
                                
//                                Spacer()
                                
                                // INFOS DO GRAO
                                
                                VStack{
                                    VStack{
                                        Text("\(bean.brand)")
                                            .foregroundStyle(.gray)
                                            .font(.callout)
                                            .fontWeight(.semibold)
                                            .frame(width: 160,alignment: .leading)
                                            
                                        Text("\(bean.name)")
                                            .foregroundStyle(.black)
                                            .fontWeight(.semibold)
                                            .frame(width: 160,alignment: .leading)
                                    }
                                    
//                                    Spacer()
                                    
                                    
                                        HStack{
                                            Image("beanEmoji")
                                                .resizable()
                                                .frame(width: 40, height: 40)
                                            
                                            Spacer()
                                            
                                            Text("\(bean.currentGram)/\(bean.initialGram)g")
                                                .font(.title3)
                                                .fontWeight(.bold)
                                                .fontDesign(.serif)
                                                
                                        }
                                        .padding()
                                        .frame(width: 190,alignment: .leading)
                                        
                                        
                                    ProgressView(value: (Double(bean.currentGram)/Double(bean.initialGram)))
                                    // view model
                                    
                                    
                                }
                                .frame(width: 180, height: 140, alignment: .leading)
                                
                                
                            }
                        )
                    
                    
                }
        }
    }
}

#Preview {
    MainBean(bean : Bean(name: "Morango chocolatado", brand: "Versado", info: "Muito top",initialGram: 200, currentGram: 130, roast: "Média", grind: "Moído", notes: ["Chocolate", "Rosas"]))
}
