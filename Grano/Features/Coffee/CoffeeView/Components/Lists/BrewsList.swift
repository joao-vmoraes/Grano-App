import SwiftData
import SwiftUI

struct BrewsList: View {
    @Binding var selectedBrew: Brew?

    @Query(sort: \Brew.name)
    private var brews: [Brew]

    let defaultBrews = [
        Brew.V60Brew,
        Brew.ChemexBrew,
        Brew.PrensaFrancesaBrew,
        Brew.AeropressBrew,
        Brew.CleverDripperBrew,
        Brew.KalitaWaveBrew,
    ]

    private var allBrews: [Brew] {
        let nativeNames = Set(defaultBrews.map(\.name))
        let custom = brews.filter { !$0.recomended && !nativeNames.contains($0.name) }
        return defaultBrews + custom
    }

    var body: some View {
        ForEach(allBrews, id: \.self) { brew in
            Button {
                selectedBrew = brew
            } label: {
                HStack {
                    Text(brew.name)
                    Spacer()

                    if selectedBrew == brew {
                        Image(systemName: "checkmark")
                            .foregroundStyle(.blue)
                            .fontWeight(.bold)
                    }
                }
            }
        }
    }
}

#Preview {
//    List {
        BrewsList(selectedBrew: .constant(nil))
//    }
//    .modelContainer(for: Brew.self, inMemory: true)
}
