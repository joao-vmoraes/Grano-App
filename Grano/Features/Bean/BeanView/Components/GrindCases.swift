//
//  GrindCases.swift
//  Grano
//
//  Created by João vitor moraes de andrade on 24/09/26.
//

import SwiftUI

struct GrindCases: View {
    @Binding var selectedGrind: Grind?

    var body: some View {
        ForEach(Grind.allCases, id: \.self) { grind in

            Button {
                selectedGrind = grind
            } label: {
                HStack {
                    Text(grind.rawValue)

                    Spacer()

                    if selectedGrind == grind {
                        Image(systemName: "checkmark")
                            .foregroundStyle(.blue)
                            .fontWeight(.bold)
                    }
                }
            }


        }
    }
}

#Preview {
    GrindCases(selectedGrind: .constant(Grind(rawValue: "Moído")))
}
