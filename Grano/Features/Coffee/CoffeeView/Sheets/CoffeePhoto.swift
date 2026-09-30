//
//  BrewSheet1.swift
//  Grano
//
//  Created by João Vitor Moraes de Andrade on 22/09/26.
//

import SwiftUI
import PhotosUI

struct CoffeePhoto: View {
    @Binding var photo: String
    @Binding var page: Int
    @Binding var photoData: Data?
    @State private var pickerItem: PhotosPickerItem?

    var onSave: () -> Void

    @Environment(\.dismiss) var dismiss

    var body: some View {
        VStack {
            Image("coffeephoto")
                .resizable()
                .scaledToFit()
                .frame(width: 72, height: 72)
                .padding(.bottom, 25)

            HStack {
                Text("Registre o Seu Café!")
                    .frame(alignment: .leading)
                    .font(.title)
                    .fontDesign(.serif)
                    .fontWeight(.regular)
                    .foregroundStyle(.black)
                    .padding(.bottom, 20)
            }

            Form {
                Section {
                    PhotosPicker(
                        "Selecione a foto de seu pacote",
                        selection: $pickerItem,
                        matching: .images
                    )

                    if let photoData, let uiImage = UIImage(data: photoData) {
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 300, height: 450)
                            .clipped()
                    }
                } header: {
                    Text("Adicione uma foto de seu pacote")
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

//            NextButton(isDisable: false, action: { page += 1 })

            Spacer()

            NextButton(
                isDisable: false,
                action: {
                    onSave()
                    dismiss()
                    page = 1
                }
            )
        }
        .padding(.top, 100)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground).ignoresSafeArea())
        .task(id: pickerItem) {
            guard let pickerItem,
                  let data = try? await pickerItem.loadTransferable(type: Data.self),
                  let uiImage = UIImage(data: data)
            else { return }
            // comprime para não guardar a foto original (pode ter vários MB)
            photoData = uiImage.jpegData(compressionQuality: 0.7)
        }
    }
}

#Preview {
    CoffeePhoto(
        photo: .constant(""),
        page: .constant(5),
        photoData: .constant(nil),
        onSave: {}
    )
}
