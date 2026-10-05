//
//  howManyCups.swift
//  Grano
//
//  Created by Maria Clara Souza  on 01/10/26.
//

import SwiftUI

struct HowManyCups: View {
    @Bindable var coffee: Coffee
    
    var body: some View {
        
        ZStack(alignment: .center) {
            Capsule()
                .stroke(Color("AccentColor"), lineWidth: 1)
                .frame(height: 70)
                
            
            HStack(alignment: .center) {
                
                Image(systemName: "cup.and.saucer.fill")
                    .foregroundStyle(Color.black)
                    .font(.system(size: 29))
                Spacer()
                Text(String(coffee.cup!))
                    .fontDesign(.serif)
                    .font(.title)
            }.padding(.leading, 40)
                .padding(.trailing, 40)
        }
        
        .containerRelativeFrame(.horizontal) { largura, _ in
            largura * 0.90
        }
        
    }
}

#Preview {
    HowManyCups(  coffee: Coffee(
        name: "",
        info: "jdgajdgkjasdjksagkdkjagsd" ,
        cup: 4,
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
    ))
}
