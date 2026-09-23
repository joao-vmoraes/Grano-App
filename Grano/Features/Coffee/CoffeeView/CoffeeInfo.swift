//
//  CoffeeInfo.swift
//  Grano
//
//  Created by Luísa Simões on 15/09/26.
//

import SwiftUI

struct CoffeeInfo : View {
    var body: some View {
        
        ScrollView(showsIndicators : false){
            VStack (alignment: .center, spacing: 38) {
                HeadercoffeeInfo()
                
                VStack (alignment: .leading, spacing: 15) {
                    Text("Grão utilizado")
                        .padding(.leading)
                        .foregroundStyle(.secondary)
                    BeanUsed()
                }
                HStack {
//                    Tags()
                }
                
                VStack (alignment: .leading, spacing: 15){
                    Text("Quantidade de café e água utilizados")
                        .padding(.leading)
                        .foregroundStyle(.secondary)
                    HStack{
                        GramsUsed()
                        WaterUsed()
                        
                    }
                }
                
                VStack(alignment: .leading, spacing: 15){
                    Text("Método de Preparo")
                        .padding(.leading)
                        .foregroundStyle(.secondary)
                    BrewMethod()
                    
                }
                
                VStack{
                    
                    Text("problemas no sabor")
                        .padding(.trailing, 160)
                        .foregroundStyle(.secondary)
                    FlavorIssueTags()
                    FlavorIssueTags()
                    
                    
                }
                VStack(alignment: .leading){
                    
                    Text("Minhas considerações")
                        .padding(.leading)
                        .foregroundStyle(.secondary)
                    UserComment()
                    
                    
                }
                
            }
        }
        
            
            
        }
        
        
    }


#Preview {
    CoffeeInfo()
}
