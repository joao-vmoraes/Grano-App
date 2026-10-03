//
//  Tags.swift
//  Grano
//
//  Created by Débora Lemos on 17/09/26.
//

import SwiftUI

struct BeanInfo: View {
    @Bindable var bean: Bean

    var body: some View {
        ScrollView {
            VStack {
                VStack(spacing: 10) {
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
                        .clipped()
//                        .background(.quinary)
                        .cornerRadius(20)

                    Text("\(bean.brand)")
                        .foregroundStyle(.gray)
                        .font(.title3)
                        .fontWeight(.semibold)

                    Text("\(bean.name)")
                        .font(.title)
                    
                    // Colocar estrelas nesse campo
                    Rating(rating: 4.0)

                    // Colocar notas do grão nesse campo
                    TagsOverview(bean: bean)
                        .padding(.top, 10)
                }

                .padding(15)
                
                VStack(spacing: 20) {
                    BeanUpdate(bean: bean)

                    // Colocar detalhes
                    if bean.info != nil {
                        Text("Detalhes")
                            .foregroundStyle(.secondary)
                            .frame(width: 350, alignment: .leading)

                        Text(bean.info!)
                            .padding(20)
                            .frame(maxWidth: 370, alignment: .leading)
                            .background(.quinary)
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                    }
                }
            }
            .navigationTitle("Ola")
        }
    }
}

#Preview {
    BeanInfo(
        bean: Bean(
            name: "oi",
            brand: "oi",
            info: "oi",
            initialGram: 5,
            currentGram: 5,
            roast: "Torra média",
            grind: "Em grão",
            notes: ["Chocolate"]
        )
    )
}
