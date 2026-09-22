//
//  ActiveBean.swift
//  Grano
//
//  Created by Débora Lemos on 17/09/26.
//

import SwiftUI

struct ActiveBean: View {
    var body: some View {
        ZStack (alignment: .leading){
            
            Rectangle()
                .frame(width: 176, height: 121)
                .cornerRadius(20)
                .foregroundColor(Color.gray)
            
            VStack{
                VStack (alignment: .trailing){
                    
                    HStack (alignment: .top){
                        Image("packageDefault")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 64, height: 60)
                            .padding(.leading,2)
                        
                        
                        VStack (alignment: .trailing){
                            ZStack {
                                Capsule()
                                    .frame(width: 76, height: 24)
                                Text("Grão Atual")
                                    .font(.caption)
                                    .bold()
                                    .foregroundStyle(Color.white)
                            }
                            
                            HStack{
                                Text("250/")
                                Text("250")
                            } .fontDesign(.serif)
                                .font(.title3)
                                .padding(.top, 5)
                            
                        } .padding(.leading, 7)
                    }
                }
                
                ProgressView(value: 1)
                    .frame(width: 150)
                    .padding(.leading, 13)
            }
        }
    }
}
#Preview {
    ActiveBean()
}
