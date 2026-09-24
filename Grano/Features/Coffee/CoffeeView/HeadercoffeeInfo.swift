//
//  HeadercoffeeInfo.swift
//  Grano
//
//  Created by Maria Clara Souza  on 22/09/26.
//

import SwiftUI

struct HeadercoffeeInfo: View {
    var body: some View {
        
        VStack (spacing: 10){
            
            //            Image("\(coffee.photo ?? "packageExample")")
            Image("")
                .resizable()
                .frame(width: 150, height: 145)
                .padding()
                .background(.quinary)
                .cornerRadius(20)
            
            Text("Expresso")
            //            Text("\(coffee.name)")
            //                    .padding(2)
                .fontDesign(.serif)
                .font(.title)
                .fontWeight(.semibold)
            
            Rating(rating: 4)
        }
    }
}

#Preview {
    HeadercoffeeInfo()
}
