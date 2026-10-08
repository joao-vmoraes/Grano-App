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
    
    private let pages: [OnboardingPageModel] = [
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
        ZStack {
            Image("FundoOnboarding")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            
            
            
            VStack(spacing: 15) {
                Text("Seu café especial\nem mãos com o Grano!")
                    .font(.custom("Georgia-Bold", size: 30))
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.white)
                    .padding(.top, 90)
                
                //                Spacer()
                
                ScrollView(.horizontal, showsIndicators: false) {
                    LazyHStack(spacing: 45) {
                        ForEach(pages) { page in
                            OnboardingPage(page: page)
                                .containerRelativeFrame(.horizontal) { width, _ in
                                    width * 0.78
                                }
                            //                                .frame(width: 300)
                                .frame(height: 390)
                                .id(page.id)
                        }
                    }
                    .scrollTargetLayout()
                }
                .contentMargins(.horizontal, 10, for: .scrollContent)
                .scrollTargetBehavior(.viewAligned)
                .scrollPosition(id: $currentID)
                .padding(.leading)
                
                Spacer()
                
                    Toggle(isOn: $hasReadPrivacyPolicy) {
                    HStack(spacing:4) {
                        Text("Eu li e concordo com a")
                        Link("Política de Privacidade", destination: URL(string: "https://deblemos.github.io/grano/privacidade.html")!)
                        .underline()
                    
                    }
                    .foregroundStyle(.white)
                    .font(.subheadline)
                    .bold()

                }
                .toggleStyle(CheckboxToggleStyle())
                .padding()
                
                Button {
                    withAnimation {
                        hasSeenOnboarding = true
                    }
                } label: {
                    Text("Vamos começar")
                        .font(.system(size: 22, weight: .medium))
                        .foregroundStyle(hasReadPrivacyPolicy ? .white: .gray)
                    
                }
                .disabled(!hasReadPrivacyPolicy)
                .frame(maxWidth: 340)
                .buttonStyle(.borderedProminent)
                .controlSize(.extraLarge)
                .background(
                    Capsule()
                        .stroke(hasReadPrivacyPolicy ?
                                (Color(red: 0.84, green: 0.79, blue: 0.75))
                                : (Color.gray)
                                    , lineWidth: 5))
                        .buttonSizing(.flexible)
                        .padding(.horizontal, 24)
                        .padding(.bottom, UIDevice().isIPhoneSE ? 110 : 50)
                    }

        }
    }
}

struct CheckboxToggleStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        HStack {
            Image(systemName: configuration.isOn ? "checkmark.square.fill" : "square")
                .foregroundStyle(.white)
                .onTapGesture {
                    configuration.isOn.toggle()
                }
            configuration.label
        }
    }
}

#Preview {
    OnboardingView(hasSeenOnboarding: .constant(false))
}


