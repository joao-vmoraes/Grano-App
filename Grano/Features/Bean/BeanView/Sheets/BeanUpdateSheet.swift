//
//  BeanUpdate.swift
//  Grano
//
//  Created by João vitor moraes de andrade on 03/10/26.
//

import SwiftUI

struct BeanUpdateSheet: View {
    var body: some View {
        NavigationStack {
            
            VStack{
                Image("BeanSheetIcon")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 72, height: 72)
                    .padding(.bottom, 25)

                Form{
                    
                }
            }
        }
    }
}

#Preview {
    BeanUpdateSheet()
}
