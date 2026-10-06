//
//  TipKit.swift
//  Grano
//
//  Created by Débora Lemos on 05/10/26.
//

import TipKit

struct AddBeanTip: Tip {
    var title: Text {
        Text("Adicione um novo grão")
    }

    var message: Text? {
        Text("Cadastre seus grãos de café para acompanhar suas informações e quantidade disponível.")
    }

    var image: Image? {
        Image(systemName: "plus.circle")
    }
}


//struct AddCoffeeTip:

