//
//  MainBean.swift
//  Grano
//
//  Created by Débora Lemos on 17/09/26.
//

import SwiftUI

struct MainBean: View {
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

            Rectangle()
                .foregroundStyle(.white)  // verificar a cor depois
                .frame(width: 360, height: 176)
                .cornerRadius(20)
                .overlay(
                    HStack {
                        Group{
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
                        .frame(width: 150, height: 160)
                            .cornerRadius(18)


                        VStack {
                            VStack {
                                Text("\(bean.brand)")
                                    .foregroundStyle(.gray)
                                    .font(.callout)
                                    .fontWeight(.semibold)
                                    .frame(width: 160, alignment: .leading)

                                Text("\(bean.name)")
                                    .foregroundStyle(.black)
                                    .fontWeight(.semibold)
                                    .frame(width: 160, alignment: .leading)
                            }

                            //                                    Spacer()

                            HStack {
                                Image("beanDefault")
                                    .resizable()
                                    .frame(width: 40, height: 40)

                                Spacer()
                                
                                // Adiciona logica de g e Kg na View
                                if bean.initialGram < 1000{
                                    Text("\(bean.currentGram)/\(bean.initialGram)g")
                                        .font(.title3)
                                        .fontWeight(.bold)
                                        .fontDesign(.serif)
                                } else if bean.currentGram >= 1000{
                                    Text("\(String(format: "%.1f", Double(bean.currentGram) / 1000))kg/\(String(format: "%.1f", Double(bean.initialGram) / 1000))kg")
                                        .font(.title3)
                                        .fontWeight(.bold)
                                        .fontDesign(.serif)
                                } else {
                                    Text("\(bean.currentGram)g/\(String(format: "%.1f", Double(bean.initialGram) / 1000))kg")
                                        .font(.title3)
                                        .fontWeight(.bold)
                                        .fontDesign(.serif)
                                }

                            }
                            .padding()
                            .frame(width: 190, alignment: .leading)
                            
                            
                            //MARK: PROGRESSVIEW
                            ProgressView(
                                value: (Double(bean.currentGram)
                                    / Double(bean.initialGram))
                            ).tint(
                                percentage <= 0.30
                                    ? .red
                                    : percentage <= 0.60
                                        ? .yellow
                                        : .green
                            )
                            .frame(width: 160)
                            // view model

                        }
                        .frame(width: 180, height: 140, alignment: .leading)

                    }
                )

        }
    }
}

#Preview {
    MainBean(
        bean: Bean(
            name: "Morango chocolatado",
            brand: "Versado",
            info: "Muito top",
            initialGram: 1600,
            currentGram: 1300,
            roast: "Média",
            grind: "Moído",
            notes: ["Chocolate", "Rosas"]
        )
    )
}
