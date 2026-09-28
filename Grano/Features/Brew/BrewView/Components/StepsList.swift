import SwiftUI

struct StepsList: View {
    var steps: [Step]

    var body: some View {
        VStack(spacing: 0) {
            ForEach(Array(steps.enumerated()), id: \.element.name) { index, step in
                HStack(spacing: 30) {
                    Text(String(format: "%02d", index + 1))
                        .bold()
                        .fontDesign(.serif)
                        .font(.largeTitle)

                    Text(step.name)

                    Spacer()

                    HStack(spacing: 8) {
                        Image(systemName: "clock.arrow.trianglehead.counterclockwise.rotate.90")
                            .font(.title2)

                        Text("\(step.timer) s")
                    }
                }
                .frame(height: 70)
                .padding(.horizontal)

                if index < steps.count - 1 {
                    Divider()
                }
            }
        }
    }
}

#Preview {
    StepsList(steps: Step.V60)
}
