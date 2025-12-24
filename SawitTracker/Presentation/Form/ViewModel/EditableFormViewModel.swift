//
//  EditableFormViewModel.swift
//  SawitTracker
//
//  Created by Patrick Samuel Owen Saritua Sinaga on 23/12/25.
//

import SwiftUI
import SwiftData

@MainActor
final class EditableFormViewModel: ObservableObject {
    @Published var title: String = ""
    @Published var date: Date = Date()
    @Published var totalWeight: String = ""
    @Published var totalHarvestCost: String = ""
    @Published var totalCuraintCost: String = ""
    @Published var tbsPrice: Decimal? = nil
    
    var isFormValid: Bool {
        !title.isEmpty &&
        !totalWeight.isEmpty &&
        !totalHarvestCost.isEmpty &&
        tbsPrice ?? 0 > 0
    }
    
    private var editingItem: SawitForm?
    
    func save(context: ModelContext) {
        guard isFormValid else { return }
        
        let sawitForm = SawitForm(
            title: title,
            date: date,
            totalWeight: Double(totalWeight) ?? 0,
            totalHarvestCost: Double(totalHarvestCost) ?? 0,
            totalCuraintCost: Double(totalCuraintCost) ?? 0,
            tbsPrice: tbsPrice ?? 0
        )
        
        context.insert(sawitForm)
    }
    
    func startEditing(_ item: SawitForm) {
        editingItem = item
        
        title = item.title
        date = item.date
        totalWeight = String(Int(item.totalWeight))
        totalHarvestCost = String(Int(item.totalHarvestCost))
        totalCuraintCost = String(Int(item.totalCuraintCost))
        tbsPrice = item.tbsPrice
    }
    
    func update() {
        guard let item = editingItem, isFormValid else { return }
        
        item.title = title
        item.date = date
        item.totalWeight = Double(totalWeight) ?? 0
        item.totalHarvestCost = Double(totalHarvestCost) ?? 0
        item.totalCuraintCost = Double(totalCuraintCost) ?? 0
        item.tbsPrice = tbsPrice ?? 0
    }
    
    func delete(context: ModelContext, item: SawitForm?) {
        guard let item = item else { return }
        context.delete(item)
    }
    
    func setupItemValue(sawitForm: SawitForm) {
        title = sawitForm.title
        date = sawitForm.date
        totalWeight = String(sawitForm.totalWeight)
        totalHarvestCost = String(sawitForm.totalHarvestCost)
        totalCuraintCost = String(sawitForm.totalCuraintCost)
        tbsPrice = sawitForm.tbsPrice
    }
}
