//
//  StepsList.swift
//  Grano
//
//  Created by Maria Clara Souza  on 22/09/26.
//

import SwiftUI

struct StepsList: View {
    var body: some View {
        
        List{
           
            HStack (spacing: 40 ) {
                Text("01")
                    .bold()
                    .fontDesign(.serif)
                    .font(.largeTitle)
                
                Text("ferver água")
                    .multilineTextAlignment(.center)
                
                HStack{
                    Image(systemName: "clock.arrow.trianglehead.counterclockwise.rotate.90")
                        .font(.title2)
                    
                    Text("3 mins")
                }
            }
            .padding(.leading)
            .padding(.trailing)
            .frame(height: 70)
            
           
            
        }
        
        
    }
}

#Preview {
    StepsList()
}

