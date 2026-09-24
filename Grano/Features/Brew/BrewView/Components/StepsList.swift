//
//  StepsList.swift
//  Grano
//
//  Created by Maria Clara Souza  on 22/09/26.
//
import SwiftUI

struct StepsList: View {
    var steps: [Step]

    var body: some View {
        List {
            ForEach(Array(steps.enumerated()), id: \.element.name) { index, step in
                HStack (spacing: 30) {
                    Text(String(format: "%02d", index + 1))
                        .bold()
                        .fontDesign(.serif)
                        .font(.largeTitle)
                    

                    Text(step.name)
                        .lineLimit(2)

                    Spacer()

                       HStack(spacing: 8) {
                           Image(systemName: "clock.arrow.trianglehead.counterclockwise.rotate.90")
                               .font(.title2)

                           Text("\(step.timer) s")
                       }
                   }
                   .frame(height: 70)
            }
        }
    }
}

#Preview {
    StepsList(steps: Step.PrensaFrancesa)
}
