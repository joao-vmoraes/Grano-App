//
//  BeanSheetMain.swift
//  Grano
//
//  Created by Luísa Simões on 22/09/26.
//

import PhotosUI
import SwiftData
//
//  BeanSheet.swift
//  Grano
//
//  Created by Luísa Simões on 22/09/26.
//
import SwiftUI

struct BeanSheetMain: View {
    @State var page: Int = 1
    @State var grams: Int = 250
    @State var beanName: String = ""
    @State var beanBrand: String = ""
    @State var info: String = ""
    @State var pickerItem: PhotosPickerItem?
    @State var pickerImage: Image?
    @State var selectedRoast: Roast?
    @State var selectedGrind: Grind?
    @State var selectedNote: [Notes] = []
    @State private var showingSheet: Bool = true

    func salvarGrao(){
        let newBean = Bean(
            name: beanName,
            brand: beanBrand,
            info: info,
            photo: "SEM FOTO",
            initialGram: grams,
            currentGram: grams,
            stars: 5,
            roast: selectedRoast!.rawValue,
            grind: selectedGrind!.rawValue,
            notes: selectedNote.map(\.rawValue)
        )

        modelContext.insert(newBean)
        do {
           try? modelContext.save()
        }
    }

    @Environment(\.modelContext) var modelContext

    var body: some View {
        List {
            Button("Show Sheet") {
                showingSheet = true

                // se o usuario sair da sheet ele volta pra primeira pagina
                if page != 1 {
                    page = 1
                }
            }
        }
        .sheet(isPresented: $showingSheet) {
            switch page {
            case 1:
                BeanSheet1(
                    beanName: $beanName,
                    beanBrand: $beanBrand,
                    page: $page
                )

            case 2:
                BeanSheet2(
                    page: $page,
                    pickerItem: $pickerItem,
                    pickerImage: $pickerImage
                )

            case 3:
                BeanSheet3(
                    page: $page,
                    selectedNote: $selectedNote
                )
                

            case 4:
                BeanSheet4(
                    page: $page,
                    selectedRoast: $selectedRoast,
                    selectedGrind: $selectedGrind
                )

            case 5:
                BeanSheet5(
                    page: $page,
                    grams: $grams
                )

            case 6:
                BeanSheet6(
                    page: $page,
                    info: $info,
                    onSave: salvarGrao
                )

            default:
                CoffeeMainSheet()
            }
        }
    }
}

#Preview {
    BeanSheetMain()
}
