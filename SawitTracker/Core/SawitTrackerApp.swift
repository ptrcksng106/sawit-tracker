//
//  SawitTrackerApp.swift
//  SawitTracker
//
//  Created by Patrick Samuel Owen Saritua Sinaga on 23/12/25.
//

import SwiftUI
import SwiftData

@main
struct SawitTrackerApp: App {
    @StateObject private var router = Router()
    
    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $router.path) {
                HomeView()
                    .navigationDestination(for: Route.self) { route in
                        switch route {
                        case .detail(let item):
                            DetailView(id: item)
                        case .editableForm(let isEditable, let id):
                            EditableFormView(isEditForm: isEditable, id: id)
                        default:
                            EmptyView()
                        }
                    }
            }
            .environmentObject(router)
        }
        .modelContainer(for: [SawitForm.self])
    }
}
