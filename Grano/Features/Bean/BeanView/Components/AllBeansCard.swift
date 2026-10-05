//
//  AllBeansCard.swift
//  Grano
//
//  Created by Débora Lemos on 17/09/26.
//

import SwiftUI
import UIKit

struct AllBeansCard: View {
    @Bindable var bean: Bean
    
    var body: some View {
        let percentage = Double(bean.currentGram)/Double(bean.initialGram)

        let progressColor: Color = {
            if percentage <= 0.30 {
                return .red
            } else if percentage <= 0.60 {
                return .yellow
            } else {
                return .green
            }
        }()
            ZStack(alignment: .top){
                Rectangle()
                    .frame(width: 160, height: 240)
                    .cornerRadius(20)
                    .foregroundStyle(Color.white)
                
                VStack(alignment: .leading){
                    Group {
                        if let data = bean.photo,
                           let uiImage = UIImage(data: data) {
                            Image(uiImage: uiImage)
                                .resizable()
                                .scaledToFill()
                        } else {
                            Image(.packageDefault)
                                .resizable()
                                .scaledToFill()
                        }
                    }
                    .frame(width: 155, height: 150, alignment: .center)
                    .clipShape(
                        UnevenRoundedRectangle(
                            topLeadingRadius: 20,
                            bottomLeadingRadius: 0,
                            bottomTrailingRadius: 0,
                            topTrailingRadius: 20
                        )
                    )

                    VStack(alignment: .leading){
                        Text("\(bean.brand)")
                            .foregroundStyle(Color.black)
                            .font(.subheadline)
                            .frame(width: 140, height: 15, alignment: .leading)
                        Text("\(bean.name)")
                            .foregroundStyle(Color.black)
                            .font(.title3)
                            .fontWeight(.semibold)
                            .frame(width: 140, height: 15, alignment: .leading)
                    } .padding(.leading)
                        .padding(.top, 5)
                    
                    
                    ProgressView(value: Double(bean.currentGram)/Double(bean.initialGram))
                            .frame(width: 130)
                            .padding(.leading, 15)
                            .tint(
                                    percentage <= 0.30
                                        ? .red
                                        : percentage <= 0.60
                                            ? .yellow
                                            : .green
                                )
                            
                    
                }
            }
        }
    }
    


#Preview {
    AllBeansCard(bean: Bean(name: "Bolo", brand: "Versado", info: "", initialGram: 23, currentGram: 23, stars: 4, roast: "Claro", grind: "Moído", notes: [""]))

}
