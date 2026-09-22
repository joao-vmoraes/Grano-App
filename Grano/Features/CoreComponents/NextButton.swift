//
//  NextButton.swift
//  Grano
//
//  Created by João vitor moraes de andrade on 16/09/26.
//

import SwiftUI

struct NextButton: View {
    @State var isDisable: Bool
    @State var action: ()
    
    var body: some View {
        
        HStack{
            Button {
                action
            } label: {
                Text("Seguinte")
                    .padding(5)
                    .frame(width: 320)
            }
            .buttonStyle(.glassProminent)
            .controlSize(.regular)
            .buttonBorderShape(.automatic)
            .tint(.blue)
            

        }
        .disabled(isDisable)
    }
}

#Preview {
    NextButton(isDisable: false, action: print("Ola Mundo"))
    NextButton(isDisable: true)
}
