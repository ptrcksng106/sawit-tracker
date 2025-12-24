//
//  Date.swift
//  SawitTracker
//
//  Created by Patrick Samuel Owen Saritua Sinaga on 24/12/25.
//

import Foundation

extension Date {
    func toIndonesianDate() -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "id_ID")
        formatter.dateFormat = "dd MMMM yyyy"
        
        return formatter.string(from: self)
    }
}
