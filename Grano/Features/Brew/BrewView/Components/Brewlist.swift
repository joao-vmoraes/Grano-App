//
//  BrewList.swift
//  Grano
//
//  Created by Débora Lemos on 17/09/26.
//

import SwiftUI

struct BrewList: View {
    var brew: Brew
    
    var body: some View {
//        Section {
            HStack {
                VStack(alignment: .leading, spacing: 20) {
                    HStack{
                        if let image = brew.image{
                            Image(image)
                                .resizable()
                                .frame(width: 30, height: 30)
                        }
                        
                        Text(brew.name)
                            .font(.title2)
                            .fontWeight(.bold)
                            .fontDesign(.serif)
                            .lineLimit(1)
                            .fixedSize(horizontal: true, vertical: false)
                    }
                    
                    BrewTagsList(brew: brew)
                }
                
                Spacer()

            }
        .padding(.vertical, 25)
        .padding(.horizontal, 25)
        .clipShape(RoundedRectangle(cornerRadius: 30))
    }
}

#Preview {
    BrewList(brew: Brew.brews[0])
}
