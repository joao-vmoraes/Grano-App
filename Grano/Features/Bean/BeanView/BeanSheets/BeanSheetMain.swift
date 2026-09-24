//
//  BeanSheetMain.swift
//  Grano
//
//  Created by Luísa Simões on 22/09/26.
//

//
//  BeanSheet.swift
//  Grano
//
//  Created by Luísa Simões on 22/09/26.
//
import SwiftUI

struct BeanSheetMain: View {
    @State var page: Int = 1
    @State private var showingSheet: Bool = true

    var body: some View {
        List {
            Button("Show Sheet") {
                showingSheet = true
            }
        }
        .sheet(isPresented: $showingSheet) {
            switch page {
            case 1:
                BeanSheet1()
            case 2:
                BeanSheet2()
            default:
                BeanSheet1()
            }
        }
    }
}

#Preview {
    BeanSheetMain()
}
