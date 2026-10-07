//
//  Untitled.swift
//  Grano
//
//  Created by Luísa Simões on 07/10/26.
//

import SwiftUI

struct OnboardingView: View {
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
                
                Button {
                    withAnimation {
                        hasSeenOnboarding = true
                    }
                } label: {
                    Text("Vamos começar")
                        .font(.system(size: 22, weight: .medium))
                        .foregroundStyle(.white)
                    
                    
                }
                .frame(maxWidth: 340)
                .buttonStyle(.borderedProminent)
                .controlSize(.extraLarge)
                //                .tint(Color(red: 0.84, green: 0.79, blue: 0.75))
                .background(
                    Capsule()
                        .stroke((Color(red: 0.84, green: 0.79, blue: 0.75)), lineWidth: 5))
                        .buttonSizing(.flexible)
//                        .shadow(color: .black.opacity(0.08), radius: 4, y: 2)
//                        .shadow(color: .black.opacity(0.06), radius: 12, y: 6)
                        .padding(.horizontal, 24)
                        .padding(.bottom, UIDevice().isIPhoneSE ? 110 : 50)
                    
                    
                    }
        }
    }
}
#Preview {
    OnboardingView(hasSeenOnboarding: .constant(false))
}


