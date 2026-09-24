//
//  BeansListComponent.swift
//  Grano
//
//  Created by João vitor moraes de andrade on 22/09/26.
//

import SwiftUI

struct BeansListComponent: View {
    @Binding var selectedBean: Bean?
    let beans : [Bean]
    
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
    BeansListComponent(
        selectedBean: .constant(nil),
        beans: []
    )
}
