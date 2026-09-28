//
//  BeansList.swift
//  Grano
//
//  Created by João Vitor Moraes de Andrade on 22/09/26.
//

import SwiftUI

struct BeansList: View {
    @Binding var selectedBean: Bean?
    let beans: [Bean]
    
    var body: some View {
        
        ForEach(beans) { bean in
            Button {
                selectedBean = bean
            } label: {
                HStack {
                    Text(bean.name)
                    Spacer()

                    if selectedBean == bean {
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
    BeansList(
        selectedBean: .constant(nil),
        beans: []
    )
}
