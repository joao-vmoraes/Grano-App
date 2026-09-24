//
//  SwiftUIView.swift
//  Grano
//
//  Created by Luísa Simões on 23/09/26.
//

import SwiftUI

struct NotesCases: View {
    @Binding var selectedNote: [Notes]

    var body: some View {
        ForEach(Notes.allCases, id: \.self) { note in
            Button {
                toggle(note)
            } label: {
                HStack {
                    Text(note.rawValue)
                        .foregroundStyle(.black)
                    Spacer()
                    if selectedNote.contains(note) {
                        Image(systemName: "checkmark")
                            .foregroundStyle(.blue)
                            .bold()
                            .padding(.trailing, 30)
                    }
                }
            }
        }
    }

    private func toggle(_ note: Notes) {
        if let index = selectedNote.firstIndex(of: note) {
            selectedNote.remove(at: index)
        } else {
            selectedNote.append(note)
        }
    }
}

#Preview {
    NotesCases(selectedNote: .constant([]))
}
