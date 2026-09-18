//
//  MainBean.swift
//  Grano
//
//  Created by Débora Lemos on 17/09/26.
//

import SwiftUI

struct MainBean: View {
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
                                Rectangle()
                                    .frame(width: 130, height: 135)
                                    .cornerRadius(20)
//                                    .padding(20)
                                
//                                Spacer()
                                
                                // INFOS DO GRAO
                                
                                VStack{
                                    VStack{
                                        Text("Versado")
                                            .foregroundStyle(.gray)
                                            .font(.callout)
                                            .fontWeight(.semibold)
                                            .frame(width: 160,alignment: .leading)
                                            
                                        Text("Bolo do Chocolate")
                                            .foregroundStyle(.black)
                                            .fontWeight(.semibold)
                                            .frame(width: 160,alignment: .leading)
                                    }
                                    
//                                    Spacer()
                                    
                                    
                                        HStack{
                                            Text("emoji")
                                            Spacer()
                                            Text("120/125G")
                                                
                                        }
                                        .padding()
                                        .frame(width: 170,alignment: .leading)
                                        
                                        
                                        
                                    ProgressView(value: 0.5)
                                    
                                    
                                }
                                .frame(width: 180, height: 140, alignment: .leading)
                                
                                
                            }
                        )
                    
                    
                }
        }
    }
}

#Preview {
    MainBean()
}
