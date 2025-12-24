//
//  SecondaryButton.swift
//  SawitTracker
//
//  Created by Patrick Samuel Owen Saritua Sinaga on 24/12/25.
//

import SwiftUI

struct SecondaryButton: View {
    let title: String
    var isFullWidth: Bool = true
    var strokeColor: Color = .primaryGreen
    var onTapped: (() -> Void)
    
    var body: some View {
        Text(title)
            .font(.regular(size: 14))
            .foregroundStyle(.deepBlueGray)
            .padding()
            .frame(maxWidth: isFullWidth ? .infinity : nil)
            .background(.white)
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(strokeColor, lineWidth: 1)
            )
            .onTapGesture {
                onTapped()
            }
    }
}
