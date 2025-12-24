//
//  EditableFormView.swift
//  SawitTracker
//
//  Created by Patrick Samuel Owen Saritua Sinaga on 23/12/25.
//

import SwiftUI
import SwiftData

struct EditableFormView: View {
    @Environment(\.modelContext) var context
    @EnvironmentObject var router: Router
    
    var isEditForm: Bool = false
    
    @StateObject private var viewModel = EditableFormViewModel()
    @State private var isToastPresented: Bool = false
    @State private var toastMessage: String = ""
    
    @Query private var items: [SawitForm]
    
    init(isEditForm: Bool, id: PersistentIdentifier?) {
        self.isEditForm = isEditForm
        
        if isEditForm {
            if let id {
                _items = Query(filter: #Predicate {
                    $0.persistentModelID == id
                })
            } else {
                _items = Query()
            }
        }
    }
    
    var body: some View {
        VStack {
            Form {
                Section("Data Hasil Panen") {
                    TextField("Lokasi Panen", text: $viewModel.title)
                    
                    DatePicker("Tanggal Panen", selection: $viewModel.date, displayedComponents: .date)
                        .datePickerStyle(.compact)
                    
                    TextField("Berat Total Buah (Kg)", text: $viewModel.totalWeight)
                        .keyboardType(.numberPad)
                    
                    TextField("Harga TBS Hari ini", value: $viewModel.tbsPrice, format: .currency(code: "IDR"))
                        .keyboardType(.decimalPad)
                }
                
                Section("Pengeluaran") {
                    TextField("Biaya Panen (Kg)", text: $viewModel.totalHarvestCost)
                        .keyboardType(.numberPad)
                    
                    TextField("Biaya Langsir (Kg)(Opsional)", text: $viewModel.totalCuraintCost)
                        .keyboardType(.numberPad)
                }
            }
            
            PrimaryButton(title: isEditForm ? "Ubah" : "Simpan") {
                updateOrAddItem(isEditForm)
            }
            .padding(.horizontal, 16)
            
            if isEditForm {
                PrimaryButton(title: "Hapus", backgroundColor: .red) {
                    deleteItem()
                }
                .padding(.horizontal, 16)
            }
        }
        .navigationTitle(isEditForm ? "Edit Form" : "Tambah Form")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                CircleIconButton(systemName: "chevron.left") {
                    router.navigateBack()
                }
            }
        }
        .task {
            if isEditForm, let sawitForm = items.first {
                viewModel.startEditing(sawitForm)
            }
        }
        .toast(isPresented: $isToastPresented, message: toastMessage)
    }
}

//MARK: Functions
extension EditableFormView {
    private func deleteItem() {
        if let sawitForm = items.first {
            viewModel.delete(context: context, item: sawitForm)
            toastMessage = "Berhasil menghapus data"
            isToastPresented.toggle()
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                router.navigateToRoot()
            }
        }
    }
    
    private func updateOrAddItem(_ isEditForm: Bool) {
        if isEditForm {
            viewModel.update()
            toastMessage = "Berhasil update data"
        } else {
            viewModel.save(context: context)
            toastMessage = "Berhasil menambahkan data"
        }
        isToastPresented.toggle()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            router.navigateToRoot()
        }
    }
}
