//
//  AllBeansCard.swift
//  Grano
//
//  Created by Débora Lemos on 17/09/26.
//

import SwiftUI

struct AllBeansCard: View {
//    @State var bean : Bean
    
    var body: some View {
            ZStack(alignment: .top){
                Rectangle()
                    .frame(width: 160, height: 240)
                    .cornerRadius(20)
                    .foregroundColor(Color.white)
                
                VStack(alignment: .leading){
                    Image("beancardtest")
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
                        Text("Marca")
                            .foregroundStyle(Color.black)
                            .font(.subheadline)
                        Text("Nome")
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
    AllBeansCard()
    //    AllBeansCard(bean : Bean(name: "Bolo de Chocolate", brand: "Versado", info: "Versado", initialGram: 300, currentGram: 300, roast: String, grind: "escura", notes: [achocolatadas]))
}
