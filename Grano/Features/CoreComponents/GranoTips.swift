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

struct AddCoffeeTip: Tip {
    var title: Text {
        Text("Adicione um café")
    }

    var message: Text? {
        Text("Para adicionar um café, adicione um grão antes na aba de Grãos.")
    }

    var image: Image? {
        Image(systemName: "cup.and.saucer")
    }
}

struct AddPersonalizedBrewTip: Tip {
    var title: Text {
        Text("Crie seu próprio método")
    }

    var message: Text? {
        Text("Você também pode adicionar o seu próprio método de preparo personalizado.")
    }

    var image: Image? {
        Image(systemName: "plus.circle")
    }
}

struct ReplenishBeanTip: Tip {
    var title: Text {
        Text("Reponha seu grão")
    }

    var message: Text? {
        Text("A quantidade do grão é descontada conforme você registra seus cafés. Use este botão para repor a quantidade quando comprar um novo pacote.")
    }

    var image: Image? {
        Image(systemName: "arrow.clockwise")
    }
}
