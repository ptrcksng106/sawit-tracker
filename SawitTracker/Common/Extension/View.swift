//
//  View.swift
//  SawitTracker
//
//  Created by Patrick Samuel Owen Saritua Sinaga on 24/12/25.
//

import SwiftUI

extension View {
    func toast(
        isPresented: Binding<Bool>,
        message: String,
        backgroundColor: Color = .white,
        textColor: Color = .deepBlueGray,
        duration: Double = 1.5
    ) -> some View {
        modifier(
            ToastModifier(
                isPresented: isPresented,
                message: message,
                backgroundColor: backgroundColor,
                textColor: textColor,
                duration: duration
            )
        )
    }
}
