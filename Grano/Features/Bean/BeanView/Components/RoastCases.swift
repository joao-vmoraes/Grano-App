//
//  SwiftUIView.swift
//  Grano
//
//  Created by Luísa Simões on 23/09/26.
//

import SwiftUI

struct RoastCases: View {
    @Binding var selectedRoast: Roast?

    var body: some View {
        ForEach(Roast.allCases, id: \.self) { roast in
            Button {
                selectedRoast = roast
            } label: {
                HStack {
                    Text(roast.rawValue)
                        .foregroundStyle(.black)
                    Spacer()
                    if selectedRoast == roast {
                        Image(systemName: "checkmark")
                            .foregroundStyle(.blue)
                            .bold()
                            .padding(.trailing, 20)
                    }
                }
            }
        }
    }
}

#Preview {
    RoastCases(selectedRoast: .constant(.média)) // troque .coarse por um case real do seu enum
}
