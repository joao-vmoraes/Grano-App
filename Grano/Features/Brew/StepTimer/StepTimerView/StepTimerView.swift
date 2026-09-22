//
//  StepTimerView.swift
//  Grano
//
//  Timer que consome os presets de Step (V60, Chemex, PrensaFrancesa, etc.)
//

import SwiftUI

struct StepTimerView: View {
    
    var steps: [Step]
    @State private var viewModel: StepTimerViewModel

    init(steps: [Step]) {
        self.steps = steps
        _viewModel = State(wrappedValue: StepTimerViewModel(steps: steps))
    }

    private func formatted(_ seconds: Int) -> String {
        String(format: "%02d:%02d", seconds / 60, seconds % 60)
    }

    var body: some View {
        Spacer()
        Spacer()
        Spacer()
        Spacer()
        Spacer()
        VStack(spacing: 24) {

            if viewModel.isFinished {
                VStack(spacing: 12) {
                    Text("Pronto!")
                        .font(.largeTitle.bold())
                    Text("Seu café está pronto para servir.")
                        .foregroundStyle(.secondary)
                }
            } else {
                Text("Etapa \(viewModel.currentIndex + 1) de \(viewModel.steps.count)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Text(viewModel.currentStep.name)
                    .font(.system(size: 25, weight: .bold, design: .serif))
                    
                    .multilineTextAlignment(.center)
                    .padding(20)

                ZStack {
                    Circle()
                        .stroke(lineWidth: 11)
                        .opacity(0.15)

                    Circle()
                        .trim(from: 0, to: viewModel.progress)
                        .stroke(style: StrokeStyle(lineWidth: 11, lineCap: .round))
                        .rotationEffect(.degrees(-90))
                        .foregroundStyle(Color.accent)
                        .animation(.linear(duration: 1), value: viewModel.progress)

                    Text(formatted(viewModel.remainingTime))
                        .font(.system(size: 44, weight: .regular))
                        .foregroundStyle(Color.accent)
                        .monospacedDigit()
                }
                .frame(width: 220, height: 220)

            }

            HStack(spacing: 32) {
                Button {
                    viewModel.reset()
                } label: {
                    Image(systemName: "arrow.counterclockwise")
                        .font(.title2)
                }

                Button {
                    viewModel.toggle()
                } label: {
                    Image(systemName: viewModel.isRunning ? "pause.fill" : "play.fill")
                        .font(.system(size: 32))
                        .padding(20)

                }

                Button {
                    viewModel.skip()
                } label: {
                    Image(systemName: "forward.end.fill")
                        .font(.title2)
                }
                
            }
            .disabled(viewModel.isFinished)
            
            
            ScrollView {
//                VStack(alignment: .leading) {
                    Text(viewModel.currentStep.info ?? "")
                    .frame(maxWidth: .infinity, alignment: .leading)
                        .font(.body)
                        .foregroundStyle(.secondary)
                        .padding(20)
                
//                }
            }
        }
        .padding()
        .onAppear {
            viewModel.start()
        }
    }
}

// MARK: - Preview

#Preview {
    StepTimerView(steps: Step.Chemex)
}
