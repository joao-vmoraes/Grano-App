//
//  StepTimerView.swift
//  Grano
//
//  Timer que consome os presets de Step (V60, Chemex, PrensaFrancesa, etc.)
//

import SwiftUI

struct StepTimerView: View {

    private let hapticGenerator = UINotificationFeedbackGenerator()

    var steps: [Step]

    @State private var viewModel: StepTimerViewModel
    @State private var hasStartedStep = false

    init(steps: [Step]) {
        self.steps = steps

        _viewModel = State(
            wrappedValue: StepTimerViewModel(steps: steps)
        )
    }

    private func formatted(_ seconds: Int) -> String {
        String(
            format: "%02d:%02d",
            seconds / 60,
            seconds % 60
        )
    }

    var body: some View {
        VStack(spacing: 24) {

            if viewModel.isFinished {

                FinishedCoffee()

            } else if !hasStartedStep {

                // MARK: - Apresentação da etapa

                Text(
                    "Etapa \(viewModel.currentIndex + 1) de \(viewModel.steps.count)"
                )
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .padding(.top, 70)

                Text(viewModel.currentStep.name)
                    .font(
                        .system(
                            size: 25,
                            weight: .bold,
                            design: .serif
                        )
                    )
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 20)

                Text(viewModel.currentStep.info ?? "")
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 20)

                Text(formatted(viewModel.currentStep.timer))
                    .font(.system(size: 32))
                    .foregroundStyle(Color.accent)

                Button {
                    hasStartedStep = true
                    viewModel.start()
                } label: {
                    Text("Iniciar etapa")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(
                            RoundedRectangle(cornerRadius: 14)
                                .fill(Color.accentColor)
                        )
                }
                .padding(.horizontal, 20)

            } else {

                // MARK: - Timer

                Text(
                    "Etapa \(viewModel.currentIndex + 1) de \(viewModel.steps.count)"
                )
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .padding(.top, 70)

                Text(viewModel.currentStep.name)
                    .font(
                        .system(
                            size: 25,
                            weight: .bold,
                            design: .serif
                        )
                    )
                    .multilineTextAlignment(.center)
                    .padding(20)

                ZStack {

                    Circle()
                        .stroke(lineWidth: 11)
                        .opacity(0.15)

                    Circle()
                        .trim(
                            from: 0,
                            to: viewModel.progress
                        )
                        .stroke(
                            style: StrokeStyle(
                                lineWidth: 11,
                                lineCap: .round
                            )
                        )
                        .rotationEffect(.degrees(-90))
                        .foregroundStyle(Color.accent)
                        .animation(
                            .linear(duration: 1),
                            value: viewModel.progress
                        )

                    Text(
                        formatted(viewModel.remainingTime)
                    )
                    .font(
                        .system(
                            size: 44,
                            weight: .regular
                        )
                    )
                    .foregroundStyle(Color.accent)
                    .monospacedDigit()
                }
                .frame(width: 220, height: 220)

                HStack(spacing: 40) {

                    Button {
                        viewModel.reset()
                        hasStartedStep = false
                    } label: {
                        Image(
                            systemName: "arrow.counterclockwise"
                        )
                        .font(.title2)
                        .bold()
                    }

                    Button {
                        viewModel.toggle()
                    } label: {
                        Image(
                            systemName: viewModel.isRunning
                            ? "pause.fill"
                            : "play.fill"
                        )
                        .font(.system(size: 32))
                        .padding(20)
                    }

                    Button {
                        viewModel.skip()
                    } label: {
                        Image(
                            systemName: "forward.end.fill"
                        )
                        .font(.title2)
                    }
                }
                .disabled(viewModel.isFinished)

                // MARK: - Instruções durante o timer

                Form {
                    Section("Instruções") {
                        ScrollView {
                            Text(
                                viewModel.currentStep.info ?? ""
                            )
                            .frame(
                                maxWidth: .infinity,
                                alignment: .leading
                            )
                            .font(.body)
                        }
                    }
                }
            }
        }
        .padding()
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity
        )
        .background(Color(.systemGray6))
        .ignoresSafeArea()

        // Quando uma etapa termina e currentIndex muda,
        // volta para a tela "Iniciar etapa".
        .onChange(of: viewModel.currentIndex) {
            hasStartedStep = false
        }
    }
}

#Preview {
    StepTimerView(steps: Step.Chemex)
}
