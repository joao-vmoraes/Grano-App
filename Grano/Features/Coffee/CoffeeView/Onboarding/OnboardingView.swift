//
//  Untitled.swift
//  Grano
//
//  Created by Luísa Simões on 07/10/26.
//

import SwiftUI

struct OnboardingView: View {
    
    @AppStorage("hasReadPrivacyPolicy") private var hasReadPrivacyPolicy = false
    @Binding var hasSeenOnboarding: Bool
    @State private var currentID: UUID?
    
    private static let pages: [OnboardingPageModel] = [
        .init(
            title: "Gerencie seus grãos",
            description: "Registre seus grãos e acompanhe a quantidade disponível",
            image: "packageDefault"
        ),
        .init(
            title: "Registre e avalie seus cafés",
            description: "Acompanhe a evolução dos seus preparos",
            image: "coffeephoto"
        ),
        .init(
            title: "Prepare com maior precisão",
            description: "Utilize métodos de preparo recomendados e crie os seus próprios métodos",
            image: "BrewOnboarding"
        )
    ]
    
    var body: some View {
        GeometryReader { geometry in
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 24) {
                    Text("Seu café especial\nem mãos com o Grano!")
                        .font(.custom("Georgia-Bold", size: 30, relativeTo: .title))
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.white)
                        .fixedSize(horizontal: false, vertical: true)
                        .padding(.horizontal, 24)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 24) {
                            ForEach(Self.pages) { page in
                                OnboardingPage(page: page)
                                    .frame(width: min(geometry.size.width * 0.78, 380))
                                    .id(page.id)
                            }
                        }
                        // Measure every card so longer text can increase the carousel's height.
                        .fixedSize(horizontal: false, vertical: true)
                        .scrollTargetLayout()
                    }
                    .contentMargins(.horizontal, 24, for: .scrollContent)
                    .scrollTargetBehavior(.viewAligned)
                    .scrollPosition(id: $currentID)

                    Spacer(minLength: 0)

                    VStack(spacing: 20) {
                        Toggle(isOn: $hasReadPrivacyPolicy) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Eu li e concordo com a")
                                Link("Política de Privacidade", destination: URL(string: "https://deblemos.github.io/grano/privacidade.html")!)
                                    .underline()
                            }
                            .foregroundStyle(.white)
                            .font(.subheadline)
                            .bold()
                            .fixedSize(horizontal: false, vertical: true)
                        }
                        .toggleStyle(CheckboxToggleStyle())
                        .frame(maxWidth: 380)

                        Button {
                            withAnimation {
                                hasSeenOnboarding = true
                            }
                        } label: {
                            Text("Vamos começar")
                                .font(.title3.weight(.medium))
                                .foregroundStyle(hasReadPrivacyPolicy ? .white : .gray)
                                .multilineTextAlignment(.center)
                                .fixedSize(horizontal: false, vertical: true)
                                .frame(maxWidth: .infinity)
                        }
                        .disabled(!hasReadPrivacyPolicy)
                        .buttonStyle(.borderedProminent)
                        .buttonBorderShape(.capsule)
                        .controlSize(.extraLarge)
                        .buttonSizing(.flexible)
                        .frame(maxWidth: 340)
                        .overlay {
                            Capsule()
                                .stroke(hasReadPrivacyPolicy ? Color(red: 0.84, green: 0.79, blue: 0.75) : .gray, lineWidth: 5)
                        }
                    }
                    .padding(.horizontal, 24)
                }
                .padding(.vertical, 24)
                .frame(minHeight: geometry.size.height)
            }
            .scrollBounceBehavior(.basedOnSize, axes: .vertical)
        }
        .background {
            GeometryReader { geometry in
                Image("FundoOnboarding")
                    .resizable()
                    .scaledToFill()
                    .frame(width: geometry.size.width, height: geometry.size.height)
                    .clipped()
            }
            .ignoresSafeArea()
        }
    }
}

struct CheckboxToggleStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        HStack(alignment: .center, spacing: 8) {
            Button {
                configuration.isOn.toggle()
            } label: {
                Image(systemName: configuration.isOn ? "checkmark.square.fill" : "square")
                    .font(.title2)
                    .foregroundStyle(.white)
                    .frame(minWidth: 44, minHeight: 44)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Aceitar Política de Privacidade")
            .accessibilityValue(configuration.isOn ? "Aceita" : "Não aceita")
            configuration.label
        }
    }
}

#Preview {
    OnboardingView(hasSeenOnboarding: .constant(false))
}
