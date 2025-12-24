//
//  TotalIncomeView.swift
//  SawitTracker
//
//  Created by Patrick Samuel Owen Saritua Sinaga on 23/12/25.
//

import SwiftUI

struct TotalIncomeView: View {
    var amountText: String
    var body: some View {
        VStack {
            ZStack {
                Circle()
                    .stroke(
                        Color.gray.opacity(0.15),
                        lineWidth: 16
                    )
                
                Circle()
                    .trim(from: 0, to: 0.3)
                    .stroke(
                        .fourthGreen,
                        style: StrokeStyle(
                            lineWidth: 16,
                            lineCap: .round
                        )
                    )
                    .rotationEffect(.degrees(-90))
                
                Circle()
                    .trim(from: 0.32, to: min(0.4 + 0.15, 1))
                    .stroke(
                        .thirdGreen,
                        style: StrokeStyle(
                            lineWidth: 16,
                            lineCap: .round
                        )
                    )
                    .rotationEffect(.degrees(-90))
                
                Circle()
                    .trim(from: 0.6, to: min(0.83 + 0.15, 1))
                    .stroke(
                        .fourthGreen,
                        style: StrokeStyle(
                            lineWidth: 16,
                            lineCap: .round
                        )
                    )
                    .rotationEffect(.degrees(-90))
                
                VStack(spacing: 6) {
                    Text("Income Total in July")
                        .font(.regular(size: 16))
                        .foregroundColor(.gray)
                    
                    Text(amountText)
                        .font(.semiBold(size: 28))
                        .fontWeight(.bold)
                }
            }
            
        }
    }
}

#Preview {
    TotalIncomeView(amountText: "Rp 100.000")
}
