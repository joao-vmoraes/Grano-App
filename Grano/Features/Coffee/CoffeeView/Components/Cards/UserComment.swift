//
//  UserComment.swift
//  Grano
//
//  Created by Maria Clara Souza  on 22/09/26.
//

import SwiftUI

struct UserComment: View {
    
    @State var coffee: Coffee
    
    var body: some View {
        VStack {
//            RoundedRectangle(cornerRadius: 20)
//                .frame(width: 355, height: 200)
//                .foregroundStyle(Color.secondary)
            
            Text(coffee.info!)
                .padding(20)
                .multilineTextAlignment(.leading)
                .containerRelativeFrame(.horizontal) { largura, _ in
                    largura * 0.90
                }
//                .foregroundStyle(.white)
//
                .background(.quinary)
                .clipShape(RoundedRectangle(cornerRadius: 20))
            
            
        }
//        .background(
//            RoundedRectangle(cornerRadius: 20)
//            
//            .foregroundStyle(Color.secondary)
//            )
           
    }
}

#Preview {
    UserComment(
        coffee: Coffee(
            name: "",
            info: "jdgajdgkjasdjksagkdkjagsd" ,
            photo: "",
            stars: 3,
            bean: Bean(
                name: "",
                brand: "",
                info: "",
                initialGram: 3,
                currentGram: 4,
                roast: "",
                grind: "",
                notes: [""]
            )
        )
    )
}
// algo a melhorar é colocar essa capsula ou rounded rect para ocupar x% da tela, dessa forma ela seria adaptável.
