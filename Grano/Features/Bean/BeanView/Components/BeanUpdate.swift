//
//  BeanUpdate.swift
//  Grano
//
//  Created by Débora Lemos on 17/09/26.
//

import SwiftUI
import TipKit

struct BeanUpdate: View {
    @State var showingSheet: Bool = false
    @Bindable var bean: Bean

    var body: some View {
        let percentage = Double(bean.currentGram) / Double(bean.initialGram)

        let progressColor: Color = {
            if percentage <= 0.30 {
                return .red
            } else if percentage <= 0.60 {
                return .yellow
            } else {
                return .green
            }
        }()

        ZStack {
            RoundedRectangle(cornerRadius: 20)
                .foregroundStyle(.white)
                .frame(width: 340, height: 170)

            VStack {
                HStack {
                    Spacer()

                    Button {
                        showingSheet.toggle()
                    } label: {
                        HStack {
                            Image(systemName: "arrow.triangle.2.circlepath")
                            Text("Repor Pacote")
                        }
                        .font(.title3)
                        .padding(5)
                        .background(
                            Capsule()
                                .fill(Color.gray.opacity(0.15))
                        )
                    }
                    .popoverTip(ReplenishBeanTip())
                    .sheet(isPresented: $showingSheet) {
                        BeanUpdateSheet(bean: bean)
                    }
                }

                Spacer()

                HStack {
                    Image("beanDefault")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 60, height: 60)

                    Spacer()

                    Text("\(bean.currentGram)")
                        .font(
                            .system(
                                size: 50,
                                weight: .bold,
                                design: .serif
                            )
                        )

                    Text("/\(bean.initialGram)g")
                        .font(
                            .system(
                                size: 25,
                                weight: .bold,
                                design: .serif
                            )
                        )
                }

                Spacer()

                ProgressView(
                    value: Double(bean.currentGram) / Double(bean.initialGram)
                )
                .tint(
                    percentage <= 0.30
                        ? .red
                        : percentage <= 0.60
                            ? .yellow
                            : .green
                )
                .padding(.top, 15)
                .padding(.bottom, 20)
            }
            .frame(width: 300, height: 150)
        }
    }
}

#Preview {
    BeanUpdate(
        bean: Bean(
            name: "Morango platinado",
            brand: "Versado",
            info: "Muito top",
            initialGram: 200,
            currentGram: 10,
            roast: "Média",
            grind: "Moído",
            notes: ["Chocolate", "Rosas"]
        )
    )
}
