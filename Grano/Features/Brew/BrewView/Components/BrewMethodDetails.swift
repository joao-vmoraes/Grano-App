//
//  BrewMethodDetails.swift
//  Grano
//
//  Created by Débora Lemos on 30/09/26.
//

import SwiftUI

struct BrewMethodDetails: View {
    let brew: Brew

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 32) {
                VStack(spacing: 10) {
                    Text(brew.name)
                        .font(
                            .system(
                                size: 34,
                                weight: .bold,
                                design: .serif
                            )
                        )

                    Text("SOBRE O MÉTODO")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .tracking(1.5)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding(.top, 40)

                if let details = brew.details {
                    let paragraphs = details
                        .components(separatedBy: "\n\n")

                    VStack(alignment: .leading, spacing: 24) {
                        ForEach(
                            Array(paragraphs.dropLast()),
                            id: \.self
                        ) { paragraph in
                            Text(paragraph)
                                .font(.body)
                                .foregroundStyle(.primary)
                                .lineSpacing(6)
                        }

                        if let lastParagraph = paragraphs.last {
                            VStack(alignment: .leading, spacing: 10) {
                                HStack(spacing: 10) {
                                    Image(systemName: "person.2")
                                        .font(.subheadline)

                                    Text("Para quem é?")
                                        .font(.headline)
                                }

                                Text(
                                    lastParagraph.replacingOccurrences(
                                        of: "Para quem é: ",
                                        with: ""
                                    )
                                )
                                .font(.body)
                                .foregroundStyle(.secondary)
                                .lineSpacing(6)
                            }
                            .padding(.top, 8)

                            Divider()
                                .padding(.top, 4)
                        }
                    }
                }
            }
            .padding(.horizontal, 28)
            .padding(.bottom, 40)
        }
        .background(Color(.systemGray6))
        .ignoresSafeArea()
    }
}

#Preview {
    BrewMethodDetails(
        brew: Brew.V60Brew
    )
}
