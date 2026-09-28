//
//  Rating.swift
//  Grano
//
//  Created by Débora Lemos on 17/09/26.
//

import SwiftUI

struct Rating: View {
    var rating: Double

    var body: some View {
        HStack(spacing: 3) {
            ForEach(1...5, id: \.self) { star in
                Image(systemName: imageName(for: star))
                    .foregroundStyle(.accent)
            }
        }
    }

    func imageName(for star: Int) -> String {
        if rating >= Double(star) {
            return "star.fill"
        }
        else if rating >= Double(star) - 0.5 {
            return "star.leadinghalf.filled"
        }
        else {
            return "star"
        }
    }
}

#Preview {
    Rating(rating: 4.0)
}
