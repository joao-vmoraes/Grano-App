//
//  ActiveBeanCard.swift
//  Grano
//
//  Created by Débora Lemos on 17/09/26.
//

import SwiftUI

struct ActiveBeanCard: View {
    let bean: Bean
    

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
        ZStack {
            RoundedRectangle(cornerRadius: 20)
                .foregroundStyle(Color.accent)

            VStack {
                VStack(spacing: 8) {
                    HStack(alignment: .bottom) {
                        Image("packageDefaultWhite")
                            .resizable()
                            .scaledToFit()
                            .frame(
                                width: UIDevice.current.isIPhoneSE ? 44 : 64,
                                height: UIDevice.current.isIPhoneSE ? 40 : 60
                            )
                        
                        Spacer() // melhor para dinamizar largura do que os pontos fixos de 50 leading
                        
                        VStack(alignment: .trailing, spacing: 6) {
                            Text("Grão Ativo") 
                                .font(UIDevice.current.isIPhoneSE ? .caption2 : .caption)
                                .bold()
                                .foregroundStyle(.black)
                                .padding(.horizontal, 5)
                                .padding(.vertical, 5)
                                .background(.white, in: Capsule())
                                .padding(.bottom)
                            
                            Text("\(bean.currentGram)/\(bean.initialGram)g")
                                .font(UIDevice.current.isIPhoneSE ? .headline : .default)
                                .fontDesign(.serif)
                                .foregroundStyle(.white)
                                .multilineTextAlignment(.leading)
                        }
                    }
                }
                
                ProgressView(
                    value: Double(bean.currentGram),
                    total: Double(bean.initialGram)
                )
                
                .tint(
                        percentage <= 0.30
                            ? .red
                            : percentage <= 0.60
                                ? .yellow
                                : .green
                    )
            }
            .padding(15)
        }
    }
}

#Preview {
    ActiveBeanCard(
        bean: Bean(
            name: "Morango chocolatado",
            brand: "Versado",
            info: "Muito top",
            initialGram: 200,
            currentGram: 100,
            roast: "Média",
            grind: "Moído",
            notes: ["Chocolate", "Rosas"]
        )
    )
}
