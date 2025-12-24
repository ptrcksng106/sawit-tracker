//
//  CalculationCardView.swift
//  SawitTracker
//
//  Created by Patrick Samuel Owen Saritua Sinaga on 23/12/25.
//

import SwiftUI

struct CalculationCardItem: Hashable {
    var id = UUID().uuidString
    let place: String
    let date: Date
    let total: Decimal
}

struct CalculationCardView: View {
    let item: CalculationCardItem
    var onTapped: (() -> Void)
    
    var body: some View {
        VStack(spacing: 6) {
            HStack {
                HStack(spacing: 0) {
                    Circle()
                        .frame(width: 20, height: 20)
                        .foregroundStyle(.fourthGreen)
                    
                    Text(" \(item.place)")
                        .font(.semiBold(size: 20))
                        .foregroundStyle(.fourthGreen)
                }
                
                Spacer()
                
                Text(item.date.toIndonesianDate())
                    .font(.regular(size: 14))
                    .foregroundStyle(.white)
            }
            
            HStack(alignment: .top) {
                Text("Total pendapatan bersih:")
                    .font(.regular(size: 14))
                    .foregroundStyle(.white)
                
                Spacer()
                
                Text(item.total.toRupiah())
                    .font(.regular(size: 14))
                    .foregroundStyle(.white)
            }
            
            HStack {
                Text("Lihat Detail")
                    .font(.regular(size: 12))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity, alignment: .trailing)
                
                Image(systemName: "chevron.right")
                    .foregroundStyle(.white)
                    .frame(width: 12, height: 12)
            }
            .padding(.top, 16)
        }
        .padding()
        .background(.black)
        .cornerRadius(16)
        .padding(.horizontal, 16)
        .onTapGesture {
            onTapped()
        }
    }
}
