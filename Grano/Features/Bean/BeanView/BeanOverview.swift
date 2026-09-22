//
//  Tags.swift
//  Grano
//
//  Created by Débora Lemos on 17/09/26.
//

import SwiftUI

struct BeanOverview: View {
    @State var bean : Bean
    
    var body: some View {
        
        ScrollView{
            VStack {
                Image("\(bean.photo ?? "packageExample")")
                    .resizable()
                    .frame(width: 130, height: 135)
                    .padding()
                    .background(.quinary)
                    .cornerRadius(20)
                
                Text("\(bean.brand)")
                    .foregroundStyle(.gray)
                    .font(.callout)
                    .fontWeight(.semibold)
                
                
                Text("\(bean.name)")
//                    .padding(2)
                    .font(.system(size: 22, weight: .bold))
                
                // Colocar estrelas nesse campo
                Text ("Estrelas")
                
                
                // Colocar notas do grao nesse campo
                HStack{
                    Tags(bean: bean)
                    Tags(bean: bean)
                    Tags(bean: bean)
                }
                
                
                // Colocar a tela de bean update aqui
                Text("Colocar bean update")
                
                
                //Colocar detalhes
                if (bean.info != nil) {
                    Text("Detalhes")
                        .foregroundStyle(.secondary)
                        .frame(width: 350 ,alignment: .leading)
                    
                    Text(bean.info!)
                        
                        .padding(20)
                            .frame(maxWidth: 370, alignment: .leading)
                            .background(.quinary)
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                        
                }
                
            }
            .navigationTitle("Ola")
        }
    }
}

#Preview {
    BeanOverview(bean:  Bean(name: "Bolo de lasanha", brand: "Versado", info: "Sabor abaunilhado com cheiro de canela, uma deicia para quem curte uma alsanha", initialGram: 200, currentGram: 180, roast: "Média", grind: "em Pó", notes: ["Achocolatado", "dsadasd"]))
}
