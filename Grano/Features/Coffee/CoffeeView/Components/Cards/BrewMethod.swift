//
//  BrewMethod.swift
//  Grano
//
//  Created by Maria Clara Souza on 22/09/26.
//

import SwiftUI

struct BrewMethod: View {
    @Bindable var brew: Brew

    var body: some View {
        ZStack(alignment: .center) {
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color("AccentColor"), lineWidth: 1)
                .frame(width: 355, height: 121)

            HStack(spacing: 30) {

                if let image = brew.image {
                    Image(image)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 60, height: 60)
                } else {
                    Image(systemName: "drop.fill")
                        .foregroundStyle(.black)
                        .font(.system(size: 30))
                }
                Text(brew.name)
                    .fontDesign(.serif)
                    .font(.title2)
    //                    .multilineTextAlignment(.center)
    //                    .lineLimit(2)
                    .frame(width: 130)
            }
          
        }
    }
}

#Preview {
    BrewMethod(
        brew: Brew(
            recomended: true,
            name: "Prensa Francesa",
            coffee: 20,
            water: 200,
            proportion: 1.15,
            steps: [],
            image: "frenchPress"
        )
    )
}
