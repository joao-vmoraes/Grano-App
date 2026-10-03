//
//  BeanUpdate.swift
//  Grano
//
//  Created by João vitor moraes de andrade on 03/10/26.
//

import SwiftUI

struct BeanUpdateSheet: View {
    @State var teste: Int = 0
    
    
    var body: some View {
            
            VStack{
                Image("BeanSheetIcon")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 72, height: 72)
                    .padding(.bottom, 25)

                Form{
                    Section {
                        
                        HStack{
                            TextField(
                                "Ml de água",
                                value: $teste,
                                format: .number
                            )
                        }
                        
                    } header: {
                        Text("sdsds")
                    }
                    
                }
                .presentationDetents([.fraction(0.9)])
                .presentationBackgroundInteraction(.automatic)
            }
            .padding(.top, 100)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color(.systemGroupedBackground).ignoresSafeArea())
        }
    }


#Preview {
    BeanUpdateSheet()
}
