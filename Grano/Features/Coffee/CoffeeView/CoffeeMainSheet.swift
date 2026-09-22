//
//  BrewSheet.swift
//  Grano
//
//  Created by João vitor moraes de andrade on 22/09/26.
//

import SwiftUI

struct CoffeeMainSheet: View {
    @State var page: Int = 1
    @State private var mostrarSheet: Bool = true
    @State var name: String = ""
    
    var body: some View {
            Button("Abrir Sheet") {
                mostrarSheet = true
            }
            .sheet(isPresented: $mostrarSheet) {
                switch page {
                case 1:
                    CoffeeSheet1()
                default:
                    CoffeeSheet1()
                }
                }
            
            }
           
        }

#Preview {
    CoffeeMainSheet()
}
