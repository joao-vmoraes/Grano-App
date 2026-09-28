//
//  Brewlist.swift
//  Grano
//
//  Created by Débora Lemos on 17/09/26.
//

import SwiftUI

struct Brewlist: View {
    var brew: Brew
    
    var body: some View {
//        Section {
            HStack {
                VStack(alignment: .leading, spacing: 20) {
                    Text(brew.name)
                        .font(.title2)
                        .fontWeight(.bold)
                        .fontDesign(.serif)
                        .lineLimit(1)
                        .fixedSize(horizontal: true, vertical: false)
                    
                    BrewTagsList(brew: brew)
                }
                
                Spacer()
                
//                Image(systemName: "chevron.right")
//                    .font(.title)
            }
//        }
        .padding(.vertical, 25)
        .padding(.horizontal, 25)
//        .background(.quaternary)
        .clipShape(RoundedRectangle(cornerRadius: 30))
    }
}

#Preview {
    Brewlist(brew: Brew.brews[0])
}
