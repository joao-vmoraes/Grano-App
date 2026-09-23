//
//  UserComment.swift
//  Grano
//
//  Created by Maria Clara Souza  on 22/09/26.
//

import SwiftUI

struct UserComment: View {
    var body: some View {
        ZStack (alignment: . top){
            RoundedRectangle(cornerRadius: 20)
                .frame(width: 355, height: 200)
                .foregroundColor(Color.secondary)
            
            Text("Nao sei dizer exatamente o motivo, mas usando o metodo 4:6 me dou melhor com moagem grossa. Em breve pegarei 1kg de algum café pra testar todo o range do meu moedor(blade r3). Talvez seja o fato do R3 gerar uma quantidade maior de fines que o k6/c3. ")
                .multilineTextAlignment(.leading)
                
                .padding(.top, 40)
                .foregroundStyle(.white)
                .font(.headline)
            
            
        }
    }
}

#Preview {
    UserComment()
}
