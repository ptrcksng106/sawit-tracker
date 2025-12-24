//
//  PrimaryButton.swift
//  SawitTracker
//
//  Created by Patrick Samuel Owen Saritua Sinaga on 23/12/25.
//

import SwiftUI

struct PrimaryButton: View {
    let title: String
    var isFullWidth: Bool = true
    var backgroundColor: Color = .primaryGreen
    var onTapped: (() -> Void)
    
    var body: some View {
        Text(title)
            .font(.regular(size: 14))
            .foregroundStyle(.white)
            .padding()
            .frame(maxWidth: isFullWidth ? .infinity : nil)
            .background(backgroundColor)
            .cornerRadius(16)
            .onTapGesture {
                onTapped()
            }
    }
}

#Preview {
    PrimaryButton(title: "Save") {
        
    }
}
