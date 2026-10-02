//
//  BeanSheetMain.swift
//  Grano
//
//  Created by Luísa Simões on 22/09/26.
//

import PhotosUI
import SwiftData
import SwiftUI

struct BeanMainSheet: View {
    @State var page: Int = 1
    @State var grams: Int = 250
    @State var beanName: String = ""
    @State var beanBrand: String = ""
    @State var info: String = ""
    @State var pickerItem: PhotosPickerItem?
    @State var pickerImage: Data?
    @State var selectedRoast: Roast?
    @State var selectedGrind: Grind?
    @State var selectedNote: [Notes] = []
    @State private var showingSheet: Bool = true

    func salvarGrao(){
        let newBean = Bean(
            name: beanName,
            brand: beanBrand,
            info: info,
            photo: pickerImage,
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
        NavigationStack {
            Group {
                switch page {
                case 1:
                    BeanName(
                        beanName: $beanName,
                        beanBrand: $beanBrand,
                        grams: $grams,
                        page: $page
                    )

                case 2:
                    BeanPhoto(
                        page: $page,
                        pickerItem: $pickerItem,
                        pickerImage: $pickerImage
                    )

                case 3:
                    BeanNotes(
                        page: $page,
                        selectedNote: $selectedNote
                    )

                case 4:
                    BeanRoast(
                        page: $page,
                        selectedRoast: $selectedRoast,
                        selectedGrind: $selectedGrind
                    )

                case 5:
                    BeanDescription(
                        page: $page,
                        info: $info,
                        onSave: salvarGrao
                    )

                default:
                    EmptyView()
                }
            }
            .toolbar {
                if page > 1 {
                    ToolbarItem(placement: .topBarLeading) {
                        Button {
                            page -= 1
                        } label: {
                            Image(systemName: "chevron.left")
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    BeanMainSheet()
}
