//
//  IncomeCardView.swift
//  SawitTracker
//
//  Created by Patrick Samuel Owen Saritua Sinaga on 24/12/25.
//

import SwiftUI

struct IncomeCardView: View {
    let sawitForm: SawitForm
    
    var body: some View {
        VStack(alignment: .center) {
            Text("Total Pendapatan Bersih")
                .foregroundStyle(.white)
                .font(.bold(size: 20))
            
            Text(sawitForm.totalIncomeNetto.toRupiah())
                .foregroundStyle(.white)
                .font(.regular(size: 18))
                .padding(.bottom, 16)
            
            VStack(spacing: 16) {
                ForEach(sawitForm.detailItems, id: \.self) { item in
                    HStack {
                        Text(item.title)
                            .foregroundStyle(.white.opacity(0.8))
                        Spacer()
                        Text(item.value)
                            .foregroundStyle(.white)
                    }
                }
            }
        }
        .padding(16)
        .padding(.bottom, 32)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(.deepBlueGray)
        )
    }
}

#Preview {
    IncomeCardView(sawitForm: .init(title: "teSt", date: Date(), totalWeight: 0, totalHarvestCost: 0, totalCuraintCost: 0, tbsPrice: 0))
}
