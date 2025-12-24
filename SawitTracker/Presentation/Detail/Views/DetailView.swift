//
//  DetailView.swift
//  SawitTracker
//
//  Created by Patrick Samuel Owen Saritua Sinaga on 23/12/25.
//

import SwiftUI
import SwiftData
import PhotosUI

struct DetailView: View {
    @EnvironmentObject var router: Router
    
    @Query private var items: [SawitForm]
    
    @State private var toastMessage: String = ""
    @State private var isToastPresented: Bool = false
    @State private var toastTextColor: Color = .deepBlueGray
    @State private var toastBackgroundColor: Color = .white
    
    init(id: PersistentIdentifier) {
        _items = Query(filter: #Predicate {
            $0.persistentModelID == id
        })
    }
    
    var body: some View {
        if let sawitForm = items.first {
            ScrollView {
                VStack {
                    IncomeCardView(sawitForm: sawitForm)
                        .padding(.top, 16)
                    
                    HStack {
                        SecondaryButton(title: "Download") {
                            let cardView = IncomeCardView(sawitForm: sawitForm)
                                .frame(width: UIScreen.main.bounds.width - 32)
                            
                            guard let image = renderImage(from: cardView) else { return }
                            
                            requestPhotoPermissionAndSave(
                                image: image,
                                onDenied: {
                                    isToastPresented.toggle()
                                    toastMessage = "Silahkan aktifkan akses gallery di setting"
                                    toastBackgroundColor = .red
                                    toastTextColor = .white
                                }
                            )
                            
                            isToastPresented.toggle()
                            toastMessage = "Berhasil menyimpan foto di galeri!"
                            toastBackgroundColor = .primaryGreen
                            toastTextColor = .white
                        }
                        
                        PrimaryButton(title: "Share") {
                            let cardView = IncomeCardView(sawitForm: sawitForm)
                                .frame(width: UIScreen.main.bounds.width - 32)
                            
                            guard let image = renderImage(from: cardView) else { return }
                            
                            shareImage(image)
                        }
                    }
                }
                .padding(.horizontal, 16)
            }
            .navigationTitle("Detail Income")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarBackButtonHidden(true)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    CircleIconButton(systemName: "chevron.left") {
                        router.navigateBack()
                    }
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        router.navigate(to: .editableForm(isEdit: true, id: sawitForm.persistentModelID))
                    } label: {
                        Text("Edit")
                            .foregroundStyle(.primaryGreen)
                            .font(.semiBold(size: 14))
                    }
                }
            }
            .toast(isPresented: $isToastPresented, message: toastMessage, backgroundColor: toastBackgroundColor, textColor: toastTextColor)
        }
    }
}

//MARK: ViewBuilder
extension DetailView {
    @ViewBuilder
    private func makeTextContent(title: String, value: String) -> some View {
        HStack {
            Text(title)
                .foregroundStyle(.white.opacity(0.8))
                .font(.semiBold(size: 14))
            
            Spacer()
            
            Text(value)
                .foregroundStyle(.white)
                .font(.regular(size: 14))
        }
    }
}

//MARK: Functions
extension DetailView {
    func renderImage(from view: some View) -> UIImage? {
        let renderer = ImageRenderer(content: view)
        renderer.scale = UIScreen.main.scale
        return renderer.uiImage
    }
    
    func saveToPhotos(_ image: UIImage) {
        UIImageWriteToSavedPhotosAlbum(image, nil, nil, nil)
    }
    
    func requestPhotoPermissionAndSave(
        image: UIImage,
        onDenied: (() -> Void)? = nil
    ) {
        let status = PHPhotoLibrary.authorizationStatus(for: .addOnly)
        
        switch status {
        case .authorized, .limited:
            UIImageWriteToSavedPhotosAlbum(image, nil, nil, nil)
            
        case .notDetermined:
            PHPhotoLibrary.requestAuthorization(for: .addOnly) { newStatus in
                DispatchQueue.main.async {
                    if newStatus == .authorized || newStatus == .limited {
                        UIImageWriteToSavedPhotosAlbum(image, nil, nil, nil)
                    } else {
                        onDenied?()
                    }
                }
            }
            
        default:
            onDenied?()
        }
    }
    
    func shareImage(_ image: UIImage) {
        let activityViewController = UIActivityViewController(activityItems: [image],applicationActivities: nil)
        
        if let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let rootVC = scene.windows.first?.rootViewController {
            
            activityViewController.popoverPresentationController?.sourceView = rootVC.view
            rootVC.present(activityViewController, animated: true)
        }
    }
}
