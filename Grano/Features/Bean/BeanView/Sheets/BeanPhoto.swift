//
//  BeanSheetImage1.swift
//  Grano
//
//  Created by Luísa Simões on 22/09/26.
//

import PhotosUI
import SwiftUI

struct BeanPhoto: View {
    @Binding var page: Int
    @Binding var pickerItem: PhotosPickerItem?
    @Binding var pickerImage: Data?

    var body: some View {
        VStack {

            Image("packageDefault")
                .resizable()
                .scaledToFit()
                .frame(width: 72, height: 72)
                .padding(.bottom, 25)
            Form {
                Section {
                    PhotosPicker(
                        "Clique aqui para selecionar a foto",
                        selection: $pickerItem,
                        matching: .images
                    )

                    if let pickerImage, let uiImage = UIImage(data: pickerImage)
                    {
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFit()
                            .frame(height: 150)
                    }
                } header: {
                    Text("Adicione Uma Foto Do Pacote do Grão")
                        .font(.title)
                        .fontDesign(.serif)
                        .fontWeight(.regular)
                        .foregroundStyle(.black)
                        .padding(.bottom, 20)
                }
                .listRowBackground(Color.white)
            }
            .presentationDetents([.fraction(0.9)])
            .presentationBackgroundInteraction(.automatic)
            NextButton(isDisable: false, action: { page += 1 })

        }
        .padding(.top, 100)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground).ignoresSafeArea())
        .task(id: pickerItem) {
            if let pickerItem {
                pickerImage = try? await pickerItem.loadTransferable(
                    type: Data.self
                )
            }
        }
    }
}

#Preview {
    BeanPhoto(
        page: .constant(2),
        pickerItem: .constant(nil),
        pickerImage: .constant(nil)
    )
}
