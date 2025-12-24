//
//  Decimal.swift
//  SawitTracker
//
//  Created by Patrick Samuel Owen Saritua Sinaga on 24/12/25.
//

import Foundation

extension Decimal {
    func toRupiah() -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "IDR"
        formatter.locale = Locale(identifier: "id_ID")
        formatter.maximumFractionDigits = 0
        
        return formatter.string(
            from: NSDecimalNumber(decimal: self)
        ) ?? "Rp 0"
    }
}
