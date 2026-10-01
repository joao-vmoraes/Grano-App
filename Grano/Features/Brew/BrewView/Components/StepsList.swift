import SwiftUI

struct StepsList: View {
    var steps: [Step]

    var body: some View {
        VStack(spacing: 0) {
            ForEach(Array(steps.enumerated()), id: \.element.name) { index, step in
                if let info = step.info {
                    DisclosureGroup {
                        Text(info)
                            .font(.body)
                            .foregroundStyle(.secondary)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.bottom, 16)
                    } label: {
                        stepRow(index: index, step: step)
                    }
                    .padding(.horizontal)
                    .padding(.trailing, 12)
                } else {
                    stepRow(index: index, step: step)
                        .padding(.horizontal)
                }

                if index < steps.count - 1 {
                    Divider()
                }
            }
        }
    }

    private func stepRow(index: Int, step: Step) -> some View {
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
    }
}

#Preview {
    StepsList(steps: Step.V60)
}
