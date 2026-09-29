//
//  AllBeansCard.swift
//  Grano
//
//  Created by Débora Lemos on 17/09/26.
//

import SwiftUI

struct AllBeansCard: View {
    @Bindable var bean: Bean
    
    var body: some View {
            ZStack(alignment: .top){
                Rectangle()
                    .frame(width: 160, height: 240)
                    .cornerRadius(20)
                    .foregroundStyle(Color.white)
                
                VStack(alignment: .leading){
                    Image(bean.photo ?? "packageDefault")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 160, height: 150)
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
                        Text("\(bean.name)")
                            .foregroundStyle(Color.black)
                            .font(.title3)
                            .fontWeight(.semibold)
                    } .padding(.leading)
                        .padding(.top, 5)
                    
                    
                        ProgressView(value: 1)
                            .frame(width: 130)
                            .padding(.leading, 15)
                            
                    
                }
            }
        }
    }
    


#Preview {
    AllBeansCard(bean: Bean(name: "Bolo", brand: "Versado", info: "", photo: "", initialGram: 23, currentGram: 23, stars: 4, roast: "Claro", grind: "Moído", notes: [""]))

}
