import SwiftData
import SwiftUI

struct CoffeeBean: View {
    @Query var beans: [Bean]
    
    @Binding var selectedBean: Bean?
    @Binding var otherIngredients: Bool
    @Binding var selectedIngredients: Set<String>
    @Binding var page: Int
    
    let availableIngredients = [
        "Leite", "Açúcar", "Canela", "Chocolate",
        "Baunilha", "Mel", "Chantilly", "Gelo"
    ]

    var body: some View {
        VStack {
            Image("packageDefault")
                .resizable()
                .scaledToFit()
                .frame(width: 72, height: 72)
                .padding(.bottom, 25)

            Form {
                Section {
                    BeansList(
                        selectedBean: $selectedBean,
                        beans: beans
                    )
                } header: {
                    Text("Qual o Grão Utilizado")
                        .font(.title)
                        .fontDesign(.serif)
                        .fontWeight(.regular)
                        .foregroundStyle(.black)
                        .padding(.bottom, 20)
                }

                Section {
                    Toggle("Outros Ingredientes", isOn: $otherIngredients.animation())
                        .toggleStyle(.switch)

                    if otherIngredients {
                        ForEach(availableIngredients, id: \.self) { ingredient in
                            Button {
                                if selectedIngredients.contains(ingredient) {
                                    selectedIngredients.remove(ingredient)
                                } else {
                                    selectedIngredients.insert(ingredient)
                                }
                            } label: {
                                HStack {
                                    Text(ingredient)
                                        .foregroundStyle(.primary)
                                    Spacer()
                                    if selectedIngredients.contains(ingredient) {
                                        Image(systemName: "checkmark")
                                            .foregroundStyle(.tint)
                                    }
                                }
                            }
                        }
                    }
                }
            }
            .onChange(of: otherIngredients) { _, isOn in
                if !isOn { selectedIngredients.removeAll() }
            }

            if beans.isEmpty {
                Text("Adicione um grão para continuar")
            }

            NextButton(isDisable: false, action: { page += 1 })
                .disabled(selectedBean == nil)
        }
        .presentationDetents([.fraction(0.9)])
        .padding(.top, 100)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground).ignoresSafeArea())
    }
}

#Preview {
    CoffeeBean(
        selectedBean: .constant(nil),
        otherIngredients: .constant(true),
        selectedIngredients: .constant([]),
        page: .constant(2)
    )
}
