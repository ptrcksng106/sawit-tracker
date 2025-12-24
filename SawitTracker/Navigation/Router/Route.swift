//
//  Route.swift
//  SawitTracker
//
//  Created by Patrick Samuel Owen Saritua Sinaga on 23/12/25.
//

import Foundation
import SwiftData

enum Route: Hashable {
    case detail(id: PersistentIdentifier)
    case editableForm(isEdit: Bool, id: PersistentIdentifier?)
}
