
//
//  BeanSheet1.swift
//  Grano
//
//  Created by Luísa Simões on 22/09/26.
//
import SwiftUI

struct BeanSheet3: View {
    @State var selectedNote : [Notes] = []
    @State var beanName: String = ""
    @State var beanBrand: String = ""
    @Binding var page : Int


    var body: some View {
        VStack {
            Image("notesImage")
                .resizable()
                .scaledToFit()
                .frame(width: 72, height: 72)
                .padding(.bottom, 25)

            Form {
                Section {
                    NotesCases(selectedNote: $selectedNote)
                    
                }
                header: {
                    Text("Escolha as notas do grão")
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
                .disabled(selectedNote.isEmpty)

        }
        .padding(.top, 100)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground).ignoresSafeArea())
    }
}

#Preview {
    BeanSheet3(page: .constant(3))
}
