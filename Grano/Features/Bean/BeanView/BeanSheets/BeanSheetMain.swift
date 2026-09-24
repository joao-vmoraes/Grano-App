//
//  BeanSheetMain.swift
//  Grano
//
//  Created by Luísa Simões on 22/09/26.
//

import PhotosUI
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
    @State private var pickerItem: PhotosPickerItem?
    @State private var pickerImage: Image?
    @State var selectedNote: [Notes] = []

    @State private var showingSheet: Bool = true

    var body: some View {
        List {
            Button("Show Sheet") {
                showingSheet = true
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
                BeanSheet3(page: $page,
                           selectedNote: $selectedNote
                )
            case 4:
                BeanSheet4(page: $page)
            case 5:
                BeanSheet5(page: $page, grams: $grams)
            default:
                EmptyView()
            }
        }
    }
}

#Preview {
    BeanSheetMain()
}
