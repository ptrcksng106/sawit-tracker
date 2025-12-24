//
//  CircleIconButton.swift
//  SawitTracker
//
//  Created by Patrick Samuel Owen Saritua Sinaga on 24/12/25.
//

import SwiftUI

struct CircleIconButton: View {
    let systemName: String
    let foregroundColor: Color
    let size: CGFloat
    var onTapped: (() -> Void)
    
    init(systemName: String, foregroundColor: Color = .primaryGreen, size: CGFloat = 8, onTapped: @escaping () -> Void) {
        self.systemName = systemName
        self.foregroundColor = foregroundColor
        self.size = size
        self.onTapped = onTapped
    }
    
    var body: some View {
        Button {
            onTapped()
        } label: {
            Image(systemName: systemName)
                .foregroundStyle(foregroundColor)
                .padding(size)
                .background(
                    Circle()
                        .fill(Color.white)
                        .shadow(radius: 1)
                )
        }
    }
}
