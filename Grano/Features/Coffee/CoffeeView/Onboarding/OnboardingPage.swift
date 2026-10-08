import SwiftUI

struct OnboardingPageModel: Identifiable {
    let id = UUID()
    let title: String
    let description: String  
    let image: String
}

struct OnboardingPage: View {
    let page: OnboardingPageModel

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(page.title)
                .font(.custom("Georgia-Bold", size: 22))
                .foregroundStyle(.black)
                .fixedSize(horizontal: false, vertical: true)

            VStack(alignment: .leading, spacing: 8) {
                Text(page.description)
                        .font(.system(size: 16))
                        .foregroundStyle(.black)
                        .fixedSize(horizontal: false, vertical: true)
                }

            Spacer(minLength: 16)

            Image(page.image)
                .resizable()
                .scaledToFit()
                .frame(maxWidth: .infinity)
        }
        .padding(.horizontal, 32)
        .padding(.vertical, 40)
        .frame(maxWidth: .infinity)
        .background(Color(red: 0.84, green: 0.79, blue: 0.75))
        .clipShape(RoundedRectangle(cornerRadius: 40, style: .continuous))
    }
}

#Preview {
    OnboardingPage(
        page: .init(
            title: "Gerencie seus grãos",
            description: "Adicione pacotes de café ao seu estoque e acompanhe o abastecimento",
            image: "onboardingGraos"
        )
    )
    .padding()
    .background(Color(red: 0.29, green: 0.19, blue: 0.15))
}
