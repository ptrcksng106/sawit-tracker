//
//  SawitForm.swift
//  SawitTracker
//
//  Created by Patrick Samuel Owen Saritua Sinaga on 23/12/25.
//

import Foundation
import SwiftData

@Model
class SawitForm {
    var title: String
    var date: Date
    var totalWeight: Double
    var totalHarvestCost: Double
    var totalCuraintCost: Double
    var tbsPrice: Decimal
    
    var totalIncomeNetto: Decimal {
        (Decimal(totalWeight) * tbsPrice) - (Decimal(totalHarvestCost * totalWeight)) - Decimal(totalCuraintCost * totalWeight)
    }
    
    var totalIncomeBrutto: Decimal {
        (Decimal(totalWeight) * tbsPrice)
    }
    
    var totalHarvestCostNetto: Decimal {
        (Decimal(totalHarvestCost * totalWeight))
    }
    
    //This should be optional
    var totalCuraintCostNetto: Decimal {
        (Decimal(totalCuraintCost * totalWeight))
    }
    
    init(title: String, date: Date, totalWeight: Double, totalHarvestCost: Double, totalCuraintCost: Double, tbsPrice: Decimal) {
        self.title = title
        self.date = date
        self.totalWeight = totalWeight
        self.totalHarvestCost = totalHarvestCost
        self.totalCuraintCost = totalCuraintCost
        self.tbsPrice = tbsPrice
    }
}

extension SawitForm {
    var detailItems: [DetailItem] {
        var items: [DetailItem] = [
            DetailItem(
                title: "Tanggal Panen",
                value: date.toIndonesianDate()
            ),
            DetailItem(
                title: "Lokasi",
                value: title
            ),
            DetailItem(
                title: "Total Berat Buah",
                value: "\(Int(totalWeight)) Kg"
            ),
            DetailItem(
                title: "Harga TBS",
                value: tbsPrice.toRupiah()
            ),
            DetailItem(
                title: "Pendapatan Kotor",
                value: totalIncomeBrutto.toRupiah()
            ),
            DetailItem(
                title: "Biaya Panen",
                value: totalHarvestCostNetto.toRupiah()
            )
        ]
        
        if totalCuraintCost > 0 {
            items.append(
                DetailItem(
                    title: "Biaya Langsir",
                    value: totalCuraintCostNetto.toRupiah()
                )
            )
        }
        
        items.append(
            DetailItem(
                title: "Pendapatan Bersih",
                value: totalIncomeNetto.toRupiah()
            )
        )
        
        return items
    }
}


struct DetailItem: Hashable {
    let title: String
    let value: String
}
